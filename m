From: "patmuk" <patmuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Fri, 10 May 2024 15:01:59 +0000
Message-ID: <243448.c2104767143@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2104767143
X-GitHub-Login: patmuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are some diffs of a locally installed flutter (downloaded from  https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/flutter_macos_arm64_3.19.4-stable.zip and unziped) and the nix flutter wrapped:

diff directories
```
bash-5.2$ /usr/bin/diff ./.toolchain/flutter-local/flutter/bin/cache/artifacts/ /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/
Common subdirectories: ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine
Common subdirectories: ./.toolchain/flutter-local/flutter/bin/cache/artifacts/gradle_wrapper and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/gradle_wrapper
Common subdirectories: ./.toolchain/flutter-local/flutter/bin/cache/artifacts/ios-deploy and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/ios-deploy
Common subdirectories: ./.toolchain/flutter-local/flutter/bin/cache/artifacts/libimobiledevice and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/libimobiledevice
Common subdirectories: ./.toolchain/flutter-local/flutter/bin/cache/artifacts/libplist and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/libplist
Common subdirectories: ./.toolchain/flutter-local/flutter/bin/cache/artifacts/material_fonts and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/material_fonts
Common subdirectories: ./.toolchain/flutter-local/flutter/bin/cache/artifacts/openssl and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/openssl
Common subdirectories: ./.toolchain/flutter-local/flutter/bin/cache/artifacts/usbmuxd and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/usbmuxd
```
diff -r
```
bash-5.2$ /usr/bin/diff -r ./.toolchain/flutter-local/flutter/bin/cache/artifacts/ /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm-profile/darwin-x64/gen_snapshot and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm-profile/darwin-x64/gen_snapshot differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm-release/darwin-x64/gen_snapshot and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm-release/darwin-x64/gen_snapshot differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm64-profile/darwin-x64/gen_snapshot and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm64-profile/darwin-x64/gen_snapshot differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-arm64-release/darwin-x64/gen_snapshot and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-arm64-release/darwin-x64/gen_snapshot differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-x64-profile/darwin-x64/gen_snapshot and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x64-profile/darwin-x64/gen_snapshot differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/android-x64-release/darwin-x64/gen_snapshot and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/android-x64-release/darwin-x64/gen_snapshot differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/FlutterMacOS and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/FlutterMacOS differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/Versions/A/FlutterMacOS and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/Versions/A/FlutterMacOS differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/Versions/Current/FlutterMacOS and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/FlutterMacOS.framework/Versions/Current/FlutterMacOS differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/flutter_tester and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/flutter_tester differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/font-subset and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/font-subset differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/gen_snapshot and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/gen_snapshot differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/gen_snapshot_arm64 and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/gen_snapshot_arm64 differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/gen_snapshot_x64 and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/gen_snapshot_x64 differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/impellerc and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/impellerc differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/libpath_ops.dylib and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/libpath_ops.dylib differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64/libtessellator.dylib and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64/libtessellator.dylib differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/FlutterMacOS and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/FlutterMacOS differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/Versions/A/FlutterMacOS and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/Versions/A/FlutterMacOS differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/Versions/Current/FlutterMacOS and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/FlutterMacOS.framework/Versions/Current/FlutterMacOS differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot_arm64 and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot_arm64 differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot_x64 and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-profile/gen_snapshot_x64 differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/FlutterMacOS and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/FlutterMacOS differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/Versions/A/FlutterMacOS and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/Versions/A/FlutterMacOS differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/Versions/Current/FlutterMacOS and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/FlutterMacOS.framework/Versions/Current/FlutterMacOS differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot_arm64 and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot_arm64 differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot_x64 and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/darwin-x64-release/gen_snapshot_x64 differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios/gen_snapshot_arm64 and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios/gen_snapshot_arm64 differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-profile/gen_snapshot_arm64 and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-profile/gen_snapshot_arm64 differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64/Flutter.framework/Flutter differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/extension_safe/Flutter.xcframework/ios-arm64_x86_64-simulator/Flutter.framework/Flutter differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/engine/ios-release/gen_snapshot_arm64 and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/engine/ios-release/gen_snapshot_arm64 differ
diff -r ./.toolchain/flutter-local/flutter/bin/cache/artifacts/gradle_wrapper/gradlew /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/gradle_wrapper/gradlew
1c1
< #!/usr/bin/env bash
---
> #!/nix/store/93haq4cas597hmsmvq3g59rjf02c5frw-bash-5.2p26/bin/bash
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/ios-deploy/ios-deploy and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/ios-deploy/ios-deploy differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/libimobiledevice/idevicescreenshot and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/libimobiledevice/idevicescreenshot differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/libimobiledevice/idevicesyslog and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/libimobiledevice/idevicesyslog differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/libimobiledevice/libimobiledevice-1.0.6.dylib and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/libimobiledevice/libimobiledevice-1.0.6.dylib differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/libplist/libplist-2.0.3.dylib and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/libplist/libplist-2.0.3.dylib differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/openssl/libcrypto.1.1.dylib and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/openssl/libcrypto.1.1.dylib differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/openssl/libssl.1.1.dylib and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/openssl/libssl.1.1.dylib differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/usbmuxd/iproxy and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/usbmuxd/iproxy differ
Binary files ./.toolchain/flutter-local/flutter/bin/cache/artifacts/usbmuxd/libusbmuxd-2.0.6.dylib and /nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/cache/artifacts/usbmuxd/libusbmuxd-2.0.6.dylib differ
```
Is the nix flutter sourced for the same zip? Strange that the binaries differ.
I noticed additionally, that the zip I use for the local installation contains the files in cache/artifacts already. It didn't look like they are changing during the build.
So

>if we were to combine them into a single derivation we'd have to rebuild(or copy) flutter itself for every artifact combination.

it looks like there are not so many combinations? Meaning, instead of a single `flutter-unwrapped` and one `flutter-wrapped` per version & system we would have the same `flutter-wrapped` deviations. Though the flutter binary would be pre-compiled.

Anyways, that might solve the issue - but it is a workaround for flutter using the `unwrapped` folder instead of the `wrapped`. Would be better to solve the root-cause. (And not deviate from the idiomatic "unwrap-build-wrap" way.)
