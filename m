From: "patmuk" <patmuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Fri, 10 May 2024 07:43:43 +0000
Message-ID: <243448.c2104102936@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2104102936
X-GitHub-Login: patmuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean [flutter](https://search.nixos.org/packages?channel=unstable&show=flutter&from=0&size=50&sort=relevance&type=packages&query=flutter) as the flutter-wrapped? I can't find a flutter-unwrapped ...
Using the linked package, I get the mentioned
```
Error (Xcode): Target release_unpack_ios failed: Error: Flutter failed to create a directory at
"/nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/artifacts".
```
Comparing my locally-installed flutter with the nix package results in:
```
/usr/bin/diff /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/ ../.toolchain/flutter-local/flutter/bin/cache/                  
```
```
Only in ../.toolchain/flutter-local/flutter/bin/cache: .dartignore
Only in ../.toolchain/flutter-local/flutter/bin/cache: LICENSE.dart_sdk_archive.md
Only in ../.toolchain/flutter-local/flutter/bin/cache: android-internal-build-artifacts.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: android-sdk.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: artifacts
Common subdirectories: /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/dart-sdk and ../.toolchain/flutter-local/flutter/bin/cache/dart-sdk
Only in ../.toolchain/flutter-local/flutter/bin/cache: downloads
Only in ../.toolchain/flutter-local/flutter/bin/cache: engine-dart-sdk.stamp
diff /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/flutter.version.json ../.toolchain/flutter-local/flutter/bin/cache/flutter.version.json
2,4c2
<   "devToolsVersion": "2.31.1",
<   "flutterVersion": "3.19.4",
<   "frameworkVersion": "3.19.4",
---
>   "frameworkVersion": "3.19.5",
7,11c5,11
<   "frameworkRevision": "nixpkgs000000000000000000000000000000000",
<   "frameworkCommitDate": "1970-01-01 00:00:00",
<   "engineRevision": "a5c24f538d05aaf66f7972fb23959d8cafb9f95a",
<   "dartSdkVersion": "3.3.2"
< }
---
>   "frameworkRevision": "300451adae589accbece3490f4396f10bdf15e6e",
>   "frameworkCommitDate": "2024-03-27 21:54:07 -0500",
>   "engineRevision": "e76c956498841e1ab458577d3892003e553e4f3c",
>   "dartSdkVersion": "3.3.3",
>   "devToolsVersion": "2.31.1",
>   "flutterVersion": "3.19.5"
> }
\ No newline at end of file
Only in ../.toolchain/flutter-local/flutter/bin/cache: flutter_sdk.stamp
Binary files /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/flutter_tools.snapshot and ../.toolchain/flutter-local/flutter/bin/cache/flutter_tools.snapshot differ
diff /nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/flutter_tools.stamp ../.toolchain/flutter-local/flutter/bin/cache/flutter_tools.stamp
1c1
< ab75bef3f909337abfe7d3b7de1ed74c1a3866fc
---
> 300451adae589accbece3490f4396f10bdf15e6e:
Only in ../.toolchain/flutter-local/flutter/bin/cache: flutter_version_check.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: flutter_web_sdk
Only in ../.toolchain/flutter-local/flutter/bin/cache: flutter_web_sdk.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: font-subset.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: gradle_wrapper.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: ios-deploy.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: ios-sdk.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: libimobiledevice.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: libplist.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: linux-sdk.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: lockfile
Only in ../.toolchain/flutter-local/flutter/bin/cache: macos-sdk.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: material_fonts.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: openssl.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: pkg
Only in ../.toolchain/flutter-local/flutter/bin/cache: usbmuxd.stamp
Only in ../.toolchain/flutter-local/flutter/bin/cache: windows-sdk.stamp
```
The contents of `flutter/bin/cache/artifacts` are (`tree ../.toolchain/flutter-local/flutter/bin/cache/artifacts `)
```
../.toolchain/flutter-local/flutter/bin/cache/artifacts
├── engine
│   ├── android-arm
│   │   ├── LICENSE.flutter_jar_zip.md
│   │   └── flutter.jar
│   ├── android-arm-profile
│   │   ├── LICENSE.flutter_jar_zip.md
│   │   ├── darwin-x64
│   │   │   ├── LICENSE.gen_snapshot.md
│   │   │   └── gen_snapshot
│   │   └── flutter.jar
│   ├── android-arm-release
│   │   ├── LICENSE.flutter_jar_zip.md
│   │   ├── darwin-x64
│   │   │   ├── LICENSE.gen_snapshot.md
│   │   │   └── gen_snapshot
│   │   └── flutter.jar
│   ├── android-arm64
│   │   ├── LICENSE.flutter_jar_zip.md
│   │   └── flutter.jar
│   ├── android-arm64-profile
│   │   ├── LICENSE.flutter_jar_zip.md
│   │   ├── darwin-x64
│   │   │   ├── LICENSE.gen_snapshot.md
│   │   │   └── gen_snapshot
│   │   └── flutter.jar
│   ├── android-arm64-release
│   │   ├── LICENSE.flutter_jar_zip.md
│   │   ├── darwin-x64
│   │   │   ├── LICENSE.gen_snapshot.md
│   │   │   └── gen_snapshot
│   │   └── flutter.jar
│   ├── android-x64
│   │   ├── LICENSE.flutter_jar_zip.md
│   │   └── flutter.jar
│   ├── android-x64-profile
│   │   ├── LICENSE.flutter_jar_zip.md
│   │   ├── darwin-x64
│   │   │   ├── LICENSE.gen_snapshot.md
│   │   │   └── gen_snapshot
│   │   └── flutter.jar
│   ├── android-x64-release
│   │   ├── LICENSE.flutter_jar_zip.md
│   │   ├── darwin-x64
│   │   │   ├── LICENSE.gen_snapshot.md
│   │   │   └── gen_snapshot
│   │   └── flutter.jar
│   ├── android-x86
│   │   ├── LICENSE.flutter_jar_zip.md
│   │   └── flutter.jar
│   ├── android-x86-jit-release
│   │   ├── LICENSE.flutter_jar_zip.md
│   │   └── flutter.jar
│   ├── common
│   │   ├── LICENSE.flutter_patched_sdk.md
│   │   ├── flutter_patched_sdk
│   │   │   ├── platform_strong.dill
│   │   │   └── vm_outline_strong.dill
│   │   └── flutter_patched_sdk_product
│   │       ├── platform_strong.dill
│   │       └── vm_outline_strong.dill
│   ├── darwin-x64
│   │   ├── FlutterMacOS.framework
│   │   │   ├── FlutterMacOS -> Versions/Current/FlutterMacOS
│   │   │   ├── Headers -> Versions/Current/Headers
│   │   │   ├── Modules -> Versions/Current/Modules
│   │   │   ├── Resources -> Versions/Current/Resources
│   │   │   └── Versions
│   │   │       ├── A
│   │   │       │   ├── FlutterMacOS
│   │   │       │   ├── Headers
│   │   │       │   │   ├── FlutterAppDelegate.h
│   │   │       │   │   ├── FlutterAppLifecycleDelegate.h
│   │   │       │   │   ├── FlutterBinaryMessenger.h
│   │   │       │   │   ├── FlutterChannels.h
│   │   │       │   │   ├── FlutterCodecs.h
│   │   │       │   │   ├── FlutterDartProject.h
│   │   │       │   │   ├── FlutterEngine.h
│   │   │       │   │   ├── FlutterMacOS.h
│   │   │       │   │   ├── FlutterMacros.h
│   │   │       │   │   ├── FlutterPlatformViews.h
│   │   │       │   │   ├── FlutterPluginMacOS.h
│   │   │       │   │   ├── FlutterPluginRegistrarMacOS.h
│   │   │       │   │   ├── FlutterTexture.h
│   │   │       │   │   └── FlutterViewController.h
│   │   │       │   ├── Modules
│   │   │       │   │   └── module.modulemap
│   │   │       │   ├── Resources
│   │   │       │   │   ├── Info.plist
│   │   │       │   │   └── icudtl.dat
│   │   │       │   └── _CodeSignature
│   │   │       │       └── CodeResources
│   │   │       └── Current -> A
│   │   ├── FlutterMacOS.framework.zip
│   │   ├── LICENSE.artifacts.md
│   │   ├── LICENSE.font_subset.md
│   │   ├── const_finder.dart.snapshot
│   │   ├── flutter_tester
│   │   ├── font-subset
│   │   ├── frontend_server.dart.snapshot
│   │   ├── gen_snapshot
│   │   ├── gen_snapshot_arm64
│   │   ├── gen_snapshot_x64
│   │   ├── icudtl.dat
│   │   ├── impellerc
│   │   ├── isolate_snapshot.bin
│   │   ├── libpath_ops.dylib
│   │   ├── libtessellator.dylib
│   │   ├── shader_lib
│   │   │   ├── BUILD.gn
│   │   │   ├── flutter
│   │   │   │   ├── BUILD.gn
│   │   │   │   └── runtime_effect.glsl
│   │   │   └── impeller
│   │   │       ├── BUILD.gn
│   │   │       ├── blending.glsl
│   │   │       ├── branching.glsl
│   │   │       ├── color.glsl
│   │   │       ├── constants.glsl
│   │   │       ├── conversions.glsl
│   │   │       ├── dithering.glsl
│   │   │       ├── external_texture_oes.glsl
│   │   │       ├── gaussian.glsl
│   │   │       ├── gradient.glsl
│   │   │       ├── path.glsl
│   │   │       ├── prefix_sum.glsl
│   │   │       ├── texture.glsl
│   │   │       ├── tile_mode.glsl
│   │   │       ├── transform.glsl
│   │   │       └── types.glsl
│   │   └── vm_isolate_snapshot.bin
│   ├── darwin-x64-profile
│   │   ├── FlutterMacOS.framework
│   │   │   ├── FlutterMacOS -> Versions/Current/FlutterMacOS
│   │   │   ├── Headers -> Versions/Current/Headers
│   │   │   ├── Modules -> Versions/Current/Modules
│   │   │   ├── Resources -> Versions/Current/Resources
│   │   │   └── Versions
│   │   │       ├── A
│   │   │       │   ├── FlutterMacOS
│   │   │       │   ├── Headers
│   │   │       │   │   ├── FlutterAppDelegate.h
│   │   │       │   │   ├── FlutterAppLifecycleDelegate.h
│   │   │       │   │   ├── FlutterBinaryMessenger.h
│   │   │       │   │   ├── FlutterChannels.h
│   │   │       │   │   ├── FlutterCodecs.h
│   │   │       │   │   ├── FlutterDartProject.h
│   │   │       │   │   ├── FlutterEngine.h
│   │   │       │   │   ├── FlutterMacOS.h
│   │   │       │   │   ├── FlutterMacros.h
│   │   │       │   │   ├── FlutterPlatformViews.h
│   │   │       │   │   ├── FlutterPluginMacOS.h
│   │   │       │   │   ├── FlutterPluginRegistrarMacOS.h
│   │   │       │   │   ├── FlutterTexture.h
│   │   │       │   │   └── FlutterViewController.h
│   │   │       │   ├── Modules
│   │   │       │   │   └── module.modulemap
│   │   │       │   ├── Resources
│   │   │       │   │   ├── Info.plist
│   │   │       │   │   └── icudtl.dat
│   │   │       │   └── _CodeSignature
│   │   │       │       └── CodeResources
│   │   │       └── Current -> A
│   │   ├── FlutterMacOS.framework.zip
│   │   ├── LICENSE.artifacts.md
│   │   ├── gen_snapshot
│   │   ├── gen_snapshot_arm64
│   │   └── gen_snapshot_x64
│   ├── darwin-x64-release
│   │   ├── FlutterMacOS.framework
│   │   │   ├── FlutterMacOS -> Versions/Current/FlutterMacOS
│   │   │   ├── Headers -> Versions/Current/Headers
│   │   │   ├── Modules -> Versions/Current/Modules
│   │   │   ├── Resources -> Versions/Current/Resources
│   │   │   └── Versions
│   │   │       ├── A
│   │   │       │   ├── FlutterMacOS
│   │   │       │   ├── Headers
│   │   │       │   │   ├── FlutterAppDelegate.h
│   │   │       │   │   ├── FlutterAppLifecycleDelegate.h
│   │   │       │   │   ├── FlutterBinaryMessenger.h
│   │   │       │   │   ├── FlutterChannels.h
│   │   │       │   │   ├── FlutterCodecs.h
│   │   │       │   │   ├── FlutterDartProject.h
│   │   │       │   │   ├── FlutterEngine.h
│   │   │       │   │   ├── FlutterMacOS.h
│   │   │       │   │   ├── FlutterMacros.h
│   │   │       │   │   ├── FlutterPlatformViews.h
│   │   │       │   │   ├── FlutterPluginMacOS.h
│   │   │       │   │   ├── FlutterPluginRegistrarMacOS.h
│   │   │       │   │   ├── FlutterTexture.h
│   │   │       │   │   └── FlutterViewController.h
│   │   │       │   ├── Modules
│   │   │       │   │   └── module.modulemap
│   │   │       │   ├── Resources
│   │   │       │   │   ├── Info.plist
│   │   │       │   │   └── icudtl.dat
│   │   │       │   └── _CodeSignature
│   │   │       │       └── CodeResources
│   │   │       └── Current -> A
│   │   ├── FlutterMacOS.framework.zip
│   │   ├── LICENSE.artifacts.md
│   │   ├── gen_snapshot
│   │   ├── gen_snapshot_arm64
│   │   └── gen_snapshot_x64
│   ├── ios
│   │   ├── Flutter.xcframework
│   │   │   ├── Info.plist
│   │   │   ├── _CodeSignature
│   │   │   │   ├── CodeDirectory
│   │   │   │   ├── CodeRequirements
│   │   │   │   ├── CodeRequirements-1
│   │   │   │   ├── CodeResources
│   │   │   │   └── CodeSignature
│   │   │   ├── ios-arm64
│   │   │   │   └── Flutter.framework
│   │   │   │       ├── Flutter
│   │   │   │       ├── Headers
│   │   │   │       │   ├── Flutter.h
│   │   │   │       │   ├── FlutterAppDelegate.h
│   │   │   │       │   ├── FlutterBinaryMessenger.h
│   │   │   │       │   ├── FlutterCallbackCache.h
│   │   │   │       │   ├── FlutterChannels.h
│   │   │   │       │   ├── FlutterCodecs.h
│   │   │   │       │   ├── FlutterDartProject.h
│   │   │   │       │   ├── FlutterEngine.h
│   │   │   │       │   ├── FlutterEngineGroup.h
│   │   │   │       │   ├── FlutterHeadlessDartRunner.h
│   │   │   │       │   ├── FlutterMacros.h
│   │   │   │       │   ├── FlutterPlatformViews.h
│   │   │   │       │   ├── FlutterPlugin.h
│   │   │   │       │   ├── FlutterPluginAppLifeCycleDelegate.h
│   │   │   │       │   ├── FlutterTexture.h
│   │   │   │       │   └── FlutterViewController.h
│   │   │   │       ├── Info.plist
│   │   │   │       ├── Modules
│   │   │   │       │   └── module.modulemap
│   │   │   │       ├── PrivacyInfo.xcprivacy
│   │   │   │       ├── _CodeSignature
│   │   │   │       │   └── CodeResources
│   │   │   │       └── icudtl.dat
│   │   │   └── ios-arm64_x86_64-simulator
│   │   │       └── Flutter.framework
│   │   │           ├── Flutter
│   │   │           ├── Headers
│   │   │           │   ├── Flutter.h
│   │   │           │   ├── FlutterAppDelegate.h
│   │   │           │   ├── FlutterBinaryMessenger.h
│   │   │           │   ├── FlutterCallbackCache.h
│   │   │           │   ├── FlutterChannels.h
│   │   │           │   ├── FlutterCodecs.h
│   │   │           │   ├── FlutterDartProject.h
│   │   │           │   ├── FlutterEngine.h
│   │   │           │   ├── FlutterEngineGroup.h
│   │   │           │   ├── FlutterHeadlessDartRunner.h
│   │   │           │   ├── FlutterMacros.h
│   │   │           │   ├── FlutterPlatformViews.h
│   │   │           │   ├── FlutterPlugin.h
│   │   │           │   ├── FlutterPluginAppLifeCycleDelegate.h
│   │   │           │   ├── FlutterTexture.h
│   │   │           │   └── FlutterViewController.h
│   │   │           ├── Info.plist
│   │   │           ├── Modules
│   │   │           │   └── module.modulemap
│   │   │           ├── PrivacyInfo.xcprivacy
│   │   │           ├── _CodeSignature
│   │   │           │   └── CodeResources
│   │   │           └── icudtl.dat
│   │   ├── LICENSE
│   │   ├── extension_safe
│   │   │   └── Flutter.xcframework
│   │   │       ├── Info.plist
│   │   │       ├── _CodeSignature
│   │   │       │   ├── CodeDirectory
│   │   │       │   ├── CodeRequirements
│   │   │       │   ├── CodeRequirements-1
│   │   │       │   ├── CodeResources
│   │   │       │   └── CodeSignature
│   │   │       ├── ios-arm64
│   │   │       │   └── Flutter.framework
│   │   │       │       ├── Flutter
│   │   │       │       ├── Headers
│   │   │       │       │   ├── Flutter.h
│   │   │       │       │   ├── FlutterAppDelegate.h
│   │   │       │       │   ├── FlutterBinaryMessenger.h
│   │   │       │       │   ├── FlutterCallbackCache.h
│   │   │       │       │   ├── FlutterChannels.h
│   │   │       │       │   ├── FlutterCodecs.h
│   │   │       │       │   ├── FlutterDartProject.h
│   │   │       │       │   ├── FlutterEngine.h
│   │   │       │       │   ├── FlutterEngineGroup.h
│   │   │       │       │   ├── FlutterHeadlessDartRunner.h
│   │   │       │       │   ├── FlutterMacros.h
│   │   │       │       │   ├── FlutterPlatformViews.h
│   │   │       │       │   ├── FlutterPlugin.h
│   │   │       │       │   ├── FlutterPluginAppLifeCycleDelegate.h
│   │   │       │       │   ├── FlutterTexture.h
│   │   │       │       │   └── FlutterViewController.h
│   │   │       │       ├── Info.plist
│   │   │       │       ├── Modules
│   │   │       │       │   └── module.modulemap
│   │   │       │       ├── PrivacyInfo.xcprivacy
│   │   │       │       ├── _CodeSignature
│   │   │       │       │   └── CodeResources
│   │   │       │       └── icudtl.dat
│   │   │       └── ios-arm64_x86_64-simulator
│   │   │           └── Flutter.framework
│   │   │               ├── Flutter
│   │   │               ├── Headers
│   │   │               │   ├── Flutter.h
│   │   │               │   ├── FlutterAppDelegate.h
│   │   │               │   ├── FlutterBinaryMessenger.h
│   │   │               │   ├── FlutterCallbackCache.h
│   │   │               │   ├── FlutterChannels.h
│   │   │               │   ├── FlutterCodecs.h
│   │   │               │   ├── FlutterDartProject.h
│   │   │               │   ├── FlutterEngine.h
│   │   │               │   ├── FlutterEngineGroup.h
│   │   │               │   ├── FlutterHeadlessDartRunner.h
│   │   │               │   ├── FlutterMacros.h
│   │   │               │   ├── FlutterPlatformViews.h
│   │   │               │   ├── FlutterPlugin.h
│   │   │               │   ├── FlutterPluginAppLifeCycleDelegate.h
│   │   │               │   ├── FlutterTexture.h
│   │   │               │   └── FlutterViewController.h
│   │   │               ├── Info.plist
│   │   │               ├── Modules
│   │   │               │   └── module.modulemap
│   │   │               ├── PrivacyInfo.xcprivacy
│   │   │               ├── _CodeSignature
│   │   │               │   └── CodeResources
│   │   │               └── icudtl.dat
│   │   └── gen_snapshot_arm64
│   ├── ios-profile
│   │   ├── Flutter.xcframework
│   │   │   ├── Info.plist
│   │   │   ├── _CodeSignature
│   │   │   │   ├── CodeDirectory
│   │   │   │   ├── CodeRequirements
│   │   │   │   ├── CodeRequirements-1
│   │   │   │   ├── CodeResources
│   │   │   │   └── CodeSignature
│   │   │   ├── ios-arm64
│   │   │   │   └── Flutter.framework
│   │   │   │       ├── Flutter
│   │   │   │       ├── Headers
│   │   │   │       │   ├── Flutter.h
│   │   │   │       │   ├── FlutterAppDelegate.h
│   │   │   │       │   ├── FlutterBinaryMessenger.h
│   │   │   │       │   ├── FlutterCallbackCache.h
│   │   │   │       │   ├── FlutterChannels.h
│   │   │   │       │   ├── FlutterCodecs.h
│   │   │   │       │   ├── FlutterDartProject.h
│   │   │   │       │   ├── FlutterEngine.h
│   │   │   │       │   ├── FlutterEngineGroup.h
│   │   │   │       │   ├── FlutterHeadlessDartRunner.h
│   │   │   │       │   ├── FlutterMacros.h
│   │   │   │       │   ├── FlutterPlatformViews.h
│   │   │   │       │   ├── FlutterPlugin.h
│   │   │   │       │   ├── FlutterPluginAppLifeCycleDelegate.h
│   │   │   │       │   ├── FlutterTexture.h
│   │   │   │       │   └── FlutterViewController.h
│   │   │   │       ├── Info.plist
│   │   │   │       ├── Modules
│   │   │   │       │   └── module.modulemap
│   │   │   │       ├── PrivacyInfo.xcprivacy
│   │   │   │       ├── _CodeSignature
│   │   │   │       │   └── CodeResources
│   │   │   │       └── icudtl.dat
│   │   │   └── ios-arm64_x86_64-simulator
│   │   │       └── Flutter.framework
│   │   │           ├── Flutter
│   │   │           ├── Headers
│   │   │           │   ├── Flutter.h
│   │   │           │   ├── FlutterAppDelegate.h
│   │   │           │   ├── FlutterBinaryMessenger.h
│   │   │           │   ├── FlutterCallbackCache.h
│   │   │           │   ├── FlutterChannels.h
│   │   │           │   ├── FlutterCodecs.h
│   │   │           │   ├── FlutterDartProject.h
│   │   │           │   ├── FlutterEngine.h
│   │   │           │   ├── FlutterEngineGroup.h
│   │   │           │   ├── FlutterHeadlessDartRunner.h
│   │   │           │   ├── FlutterMacros.h
│   │   │           │   ├── FlutterPlatformViews.h
│   │   │           │   ├── FlutterPlugin.h
│   │   │           │   ├── FlutterPluginAppLifeCycleDelegate.h
│   │   │           │   ├── FlutterTexture.h
│   │   │           │   └── FlutterViewController.h
│   │   │           ├── Info.plist
│   │   │           ├── Modules
│   │   │           │   └── module.modulemap
│   │   │           ├── PrivacyInfo.xcprivacy
│   │   │           ├── _CodeSignature
│   │   │           │   └── CodeResources
│   │   │           └── icudtl.dat
│   │   ├── LICENSE
│   │   ├── extension_safe
│   │   │   └── Flutter.xcframework
│   │   │       ├── Info.plist
│   │   │       ├── _CodeSignature
│   │   │       │   ├── CodeDirectory
│   │   │       │   ├── CodeRequirements
│   │   │       │   ├── CodeRequirements-1
│   │   │       │   ├── CodeResources
│   │   │       │   └── CodeSignature
│   │   │       ├── ios-arm64
│   │   │       │   └── Flutter.framework
│   │   │       │       ├── Flutter
│   │   │       │       ├── Headers
│   │   │       │       │   ├── Flutter.h
│   │   │       │       │   ├── FlutterAppDelegate.h
│   │   │       │       │   ├── FlutterBinaryMessenger.h
│   │   │       │       │   ├── FlutterCallbackCache.h
│   │   │       │       │   ├── FlutterChannels.h
│   │   │       │       │   ├── FlutterCodecs.h
│   │   │       │       │   ├── FlutterDartProject.h
│   │   │       │       │   ├── FlutterEngine.h
│   │   │       │       │   ├── FlutterEngineGroup.h
│   │   │       │       │   ├── FlutterHeadlessDartRunner.h
│   │   │       │       │   ├── FlutterMacros.h
│   │   │       │       │   ├── FlutterPlatformViews.h
│   │   │       │       │   ├── FlutterPlugin.h
│   │   │       │       │   ├── FlutterPluginAppLifeCycleDelegate.h
│   │   │       │       │   ├── FlutterTexture.h
│   │   │       │       │   └── FlutterViewController.h
│   │   │       │       ├── Info.plist
│   │   │       │       ├── Modules
│   │   │       │       │   └── module.modulemap
│   │   │       │       ├── PrivacyInfo.xcprivacy
│   │   │       │       ├── _CodeSignature
│   │   │       │       │   └── CodeResources
│   │   │       │       └── icudtl.dat
│   │   │       └── ios-arm64_x86_64-simulator
│   │   │           └── Flutter.framework
│   │   │               ├── Flutter
│   │   │               ├── Headers
│   │   │               │   ├── Flutter.h
│   │   │               │   ├── FlutterAppDelegate.h
│   │   │               │   ├── FlutterBinaryMessenger.h
│   │   │               │   ├── FlutterCallbackCache.h
│   │   │               │   ├── FlutterChannels.h
│   │   │               │   ├── FlutterCodecs.h
│   │   │               │   ├── FlutterDartProject.h
│   │   │               │   ├── FlutterEngine.h
│   │   │               │   ├── FlutterEngineGroup.h
│   │   │               │   ├── FlutterHeadlessDartRunner.h
│   │   │               │   ├── FlutterMacros.h
│   │   │               │   ├── FlutterPlatformViews.h
│   │   │               │   ├── FlutterPlugin.h
│   │   │               │   ├── FlutterPluginAppLifeCycleDelegate.h
│   │   │               │   ├── FlutterTexture.h
│   │   │               │   └── FlutterViewController.h
│   │   │               ├── Info.plist
│   │   │               ├── Modules
│   │   │               │   └── module.modulemap
│   │   │               ├── PrivacyInfo.xcprivacy
│   │   │               ├── _CodeSignature
│   │   │               │   └── CodeResources
│   │   │               └── icudtl.dat
│   │   └── gen_snapshot_arm64
│   └── ios-release
│       ├── Flutter.xcframework
│       │   ├── Info.plist
│       │   ├── _CodeSignature
│       │   │   ├── CodeDirectory
│       │   │   ├── CodeRequirements
│       │   │   ├── CodeRequirements-1
│       │   │   ├── CodeResources
│       │   │   └── CodeSignature
│       │   ├── ios-arm64
│       │   │   └── Flutter.framework
│       │   │       ├── Flutter
│       │   │       ├── Headers
│       │   │       │   ├── Flutter.h
│       │   │       │   ├── FlutterAppDelegate.h
│       │   │       │   ├── FlutterBinaryMessenger.h
│       │   │       │   ├── FlutterCallbackCache.h
│       │   │       │   ├── FlutterChannels.h
│       │   │       │   ├── FlutterCodecs.h
│       │   │       │   ├── FlutterDartProject.h
│       │   │       │   ├── FlutterEngine.h
│       │   │       │   ├── FlutterEngineGroup.h
│       │   │       │   ├── FlutterHeadlessDartRunner.h
│       │   │       │   ├── FlutterMacros.h
│       │   │       │   ├── FlutterPlatformViews.h
│       │   │       │   ├── FlutterPlugin.h
│       │   │       │   ├── FlutterPluginAppLifeCycleDelegate.h
│       │   │       │   ├── FlutterTexture.h
│       │   │       │   └── FlutterViewController.h
│       │   │       ├── Info.plist
│       │   │       ├── Modules
│       │   │       │   └── module.modulemap
│       │   │       ├── PrivacyInfo.xcprivacy
│       │   │       ├── _CodeSignature
│       │   │       │   └── CodeResources
│       │   │       └── icudtl.dat
│       │   └── ios-arm64_x86_64-simulator
│       │       └── Flutter.framework
│       │           ├── Flutter
│       │           ├── Headers
│       │           │   ├── Flutter.h
│       │           │   ├── FlutterAppDelegate.h
│       │           │   ├── FlutterBinaryMessenger.h
│       │           │   ├── FlutterCallbackCache.h
│       │           │   ├── FlutterChannels.h
│       │           │   ├── FlutterCodecs.h
│       │           │   ├── FlutterDartProject.h
│       │           │   ├── FlutterEngine.h
│       │           │   ├── FlutterEngineGroup.h
│       │           │   ├── FlutterHeadlessDartRunner.h
│       │           │   ├── FlutterMacros.h
│       │           │   ├── FlutterPlatformViews.h
│       │           │   ├── FlutterPlugin.h
│       │           │   ├── FlutterPluginAppLifeCycleDelegate.h
│       │           │   ├── FlutterTexture.h
│       │           │   └── FlutterViewController.h
│       │           ├── Info.plist
│       │           ├── Modules
│       │           │   └── module.modulemap
│       │           ├── PrivacyInfo.xcprivacy
│       │           ├── _CodeSignature
│       │           │   └── CodeResources
│       │           └── icudtl.dat
│       ├── LICENSE
│       ├── extension_safe
│       │   └── Flutter.xcframework
│       │       ├── Info.plist
│       │       ├── _CodeSignature
│       │       │   ├── CodeDirectory
│       │       │   ├── CodeRequirements
│       │       │   ├── CodeRequirements-1
│       │       │   ├── CodeResources
│       │       │   └── CodeSignature
│       │       ├── ios-arm64
│       │       │   └── Flutter.framework
│       │       │       ├── Flutter
│       │       │       ├── Headers
│       │       │       │   ├── Flutter.h
│       │       │       │   ├── FlutterAppDelegate.h
│       │       │       │   ├── FlutterBinaryMessenger.h
│       │       │       │   ├── FlutterCallbackCache.h
│       │       │       │   ├── FlutterChannels.h
│       │       │       │   ├── FlutterCodecs.h
│       │       │       │   ├── FlutterDartProject.h
│       │       │       │   ├── FlutterEngine.h
│       │       │       │   ├── FlutterEngineGroup.h
│       │       │       │   ├── FlutterHeadlessDartRunner.h
│       │       │       │   ├── FlutterMacros.h
│       │       │       │   ├── FlutterPlatformViews.h
│       │       │       │   ├── FlutterPlugin.h
│       │       │       │   ├── FlutterPluginAppLifeCycleDelegate.h
│       │       │       │   ├── FlutterTexture.h
│       │       │       │   └── FlutterViewController.h
│       │       │       ├── Info.plist
│       │       │       ├── Modules
│       │       │       │   └── module.modulemap
│       │       │       ├── PrivacyInfo.xcprivacy
│       │       │       ├── _CodeSignature
│       │       │       │   └── CodeResources
│       │       │       └── icudtl.dat
│       │       └── ios-arm64_x86_64-simulator
│       │           └── Flutter.framework
│       │               ├── Flutter
│       │               ├── Headers
│       │               │   ├── Flutter.h
│       │               │   ├── FlutterAppDelegate.h
│       │               │   ├── FlutterBinaryMessenger.h
│       │               │   ├── FlutterCallbackCache.h
│       │               │   ├── FlutterChannels.h
│       │               │   ├── FlutterCodecs.h
│       │               │   ├── FlutterDartProject.h
│       │               │   ├── FlutterEngine.h
│       │               │   ├── FlutterEngineGroup.h
│       │               │   ├── FlutterHeadlessDartRunner.h
│       │               │   ├── FlutterMacros.h
│       │               │   ├── FlutterPlatformViews.h
│       │               │   ├── FlutterPlugin.h
│       │               │   ├── FlutterPluginAppLifeCycleDelegate.h
│       │               │   ├── FlutterTexture.h
│       │               │   └── FlutterViewController.h
│       │               ├── Info.plist
│       │               ├── Modules
│       │               │   └── module.modulemap
│       │               ├── PrivacyInfo.xcprivacy
│       │               ├── _CodeSignature
│       │               │   └── CodeResources
│       │               └── icudtl.dat
│       └── gen_snapshot_arm64
├── gradle_wrapper
│   ├── gradle
│   │   └── wrapper
│   │       └── gradle-wrapper.jar
│   ├── gradlew
│   └── gradlew.bat
├── ios-deploy
│   ├── LICENSE
│   ├── LICENSE2
│   └── ios-deploy
├── libimobiledevice
│   ├── COPYING
│   ├── COPYING.LESSER
│   ├── idevicescreenshot
│   ├── idevicesyslog
│   ├── libimobiledevice-1.0.6.dylib
│   ├── libtasn1-AUTHORS
│   └── libtasn1-LICENSE
├── libplist
│   ├── COPYING
│   └── libplist-2.0.3.dylib
├── material_fonts
│   ├── MaterialIcons-Regular.otf
│   ├── MaterialIcons_LICENSE.txt
│   ├── Roboto-Black.ttf
│   ├── Roboto-BlackItalic.ttf
│   ├── Roboto-Bold.ttf
│   ├── Roboto-BoldItalic.ttf
│   ├── Roboto-Italic.ttf
│   ├── Roboto-Light.ttf
│   ├── Roboto-LightItalic.ttf
│   ├── Roboto-Medium.ttf
│   ├── Roboto-MediumItalic.ttf
│   ├── Roboto-Regular.ttf
│   ├── Roboto-Thin.ttf
│   ├── Roboto-ThinItalic.ttf
│   ├── RobotoCondensed-Bold.ttf
│   ├── RobotoCondensed-BoldItalic.ttf
│   ├── RobotoCondensed-Italic.ttf
│   ├── RobotoCondensed-Light.ttf
│   ├── RobotoCondensed-LightItalic.ttf
│   ├── RobotoCondensed-Regular.ttf
│   ├── RobotoCondensed_LICENSE.txt
│   ├── Roboto_LICENSE.txt
│   └── codepoints
├── openssl
│   ├── LICENSE
│   ├── libcrypto.1.1.dylib
│   └── libssl.1.1.dylib
└── usbmuxd
    ├── COPYING
    ├── iproxy
    └── libusbmuxd-2.0.6.dylib

148 directories, 494 files
```It looks like the content depends on what is used in the project ... I agree that it would be best to have them immutably managed by nix, inside the flutter package or as extra packages ... but it might be quite complicated and maintenance heavy.
Maybe having the cache directory installed locally to where nix is executed (e.g. I am using a flake in a project folder, my cache is in a subfolder of that project's root) is a more pragmatic solution? For reproducibility this could be added to the version control of the project ...

Again, I am not deep enough into nix. Hope the diffs help! (If you need more/different things just ask!).
