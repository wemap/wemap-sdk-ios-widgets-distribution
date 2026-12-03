// swift-tools-version:6.2
import PackageDescription

let version = "0.3.0"

let baseURL = "https://s3.eu-west-1.amazonaws.com/mobile.getwemap.com/releases/ios"

let package = Package(
    name: "WemapMapWidgetsSDK",
    defaultLocalization: "en",
    platforms: [.iOS("15.5")],
    products: [
        .library(name: "WemapMapWidgetsSDK", targets: ["WemapMapWidgetsSDKWrapper"])
    ],
    dependencies: [
        .package(
            url: "https://github.com/wemap/wemap-sdk-ios-distribution.git",
            exact: "1.0.0"
        ),
        .package(
            url: "https://github.com/maplibre/maplibre-gl-native-distribution.git",
            exact: "7.1.0"
        )
    ],
    targets: [
        .target(
            name: "WemapMapWidgetsSDKWrapper",
            dependencies: [
                .product(name: "WemapCoreSDK", package: "wemap-sdk-ios-distribution"),
                .product(name: "WemapMapSDK", package: "wemap-sdk-ios-distribution"),
                .product(name: "MapLibre", package: "maplibre-gl-native-distribution"),
                "WemapMapWidgetsSDKBinary"
            ]
        ),
        .binaryTarget(
            name: "WemapMapWidgetsSDKBinary",
            url: "\(baseURL)/widgets/map/\(version)/WemapMapWidgetsSDK.zip",
            checksum: "105b60ee71540ac713007e4b97a75b9f39000ac79736084a9b06fa72779ef580"
        )
    ]
)
