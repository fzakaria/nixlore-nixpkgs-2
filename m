From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter: "flutter run" works but "flutter build apk" fails
Date: Mon, 10 Aug 2020 11:37:34 +0000
Message-ID: <95071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95071
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

```
$ flutter build apk
You are building a fat APK that includes binaries for android-arm, android-arm64, android-x64.
If you are deploying the app to the Play Store, it's recommended to use app bundles or split the APK to reduce the
APK size.
    To generate an app bundle, run:
        flutter build appbundle --target-platform android-arm,android-arm64,android-x64
        Learn more on: https://developer.android.com/guide/app-bundle
    To split the APKs per ABI, run:
        flutter build apk --target-platform android-arm,android-arm64,android-x64 --split-per-abi
        Learn more on:  https://developer.android.com/studio/build/configure-apk-splits#configure-abi-split
Target android_aot_release_android-arm64 failed: ProcessException: No such file or directory
  Command: /home/arian/.cache/flutter/artifacts/engine/android-arm64-release/linux-x64/gen_snapshot --deterministic --snapshot_kind=app-aot-elf --elf=/home/arian/Projects/malice/malice2/.dart_tool/flutter_build/8109d6ad48f45602fc760afc446f8153/arm64-v8a/app.so --strip --no-causal-async-stacks --lazy-async-stacks /home/arian/Projects/malice/malice2/.dart_tool/flutter_build/8109d6ad48f45602fc760afc446f8153/app.dill
Target android_aot_release_android-arm failed: ProcessException: No such file or directory
  Command: /home/arian/.cache/flutter/artifacts/engine/android-arm-release/linux-x64/gen_snapshot --deterministic --snapshot_kind=app-aot-elf --elf=/home/arian/Projects/malice/malice2/.dart_tool/flutter_build/8109d6ad48f45602fc760afc446f8153/armeabi-v7a/app.so --strip --no-sim-use-hardfp --no-use-integer-division --no-causal-async-stacks --lazy-async-stacks /home/arian/Projects/malice/malice2/.dart_tool/flutter_build/8109d6ad48f45602fc760afc446f8153/app.dill
Target android_aot_release_android-x64 failed: ProcessException: No such file or directory
  Command: /home/arian/.cache/flutter/artifacts/engine/android-x64-release/linux-x64/gen_snapshot --deterministic --snapshot_kind=app-aot-elf --elf=/home/arian/Projects/malice/malice2/.dart_tool/flutter_build/8109d6ad48f45602fc760afc446f8153/x86_64/app.so --strip --no-causal-async-stacks --lazy-async-stacks /home/arian/Projects/malice/malice2/.dart_tool/flutter_build/8109d6ad48f45602fc760afc446f8153/app.dill
build failed.                                                           
                                                                        
FAILURE: Build failed with an exception.                                
                                                                        
* Where:                                                                
Script '/nix/store/x7afizrdw7m9s8l708v7qzj36md8bss4-flutter-stable-1.17.5-unwrapped/packages/flutter_tools/gradle/flutter.gradle' line: 882
                                                                        
* What went wrong:                                                      
Execution failed for task ':app:compileFlutterBuildRelease'.            
> Process 'command '/nix/store/x7afizrdw7m9s8l708v7qzj36md8bss4-flutter-stable-1.17.5-unwrapped/bin/flutter'' finished with non-zero exit value 1
                                                                        
* Try:                                                                  
Run with --stacktrace option to get the stack trace. Run with --info or --debug option to get more log output. Run with --scan to get full insights.
                                                                        
* Get more help at https://help.gradle.org                              
                                                                        
BUILD FAILED in 17s                                                     
Running Gradle task 'assembleRelease'...                                
Running Gradle task 'assembleRelease'... Done                      17.5s
Gradle task assembleRelease failed with exit code 1
```

**To Reproduce**
```nix
let
  sources = import (./nix/sources.nix);
  pkgs = import sources.nixpkgs { config.allowUnfree = true; config.android_sdk.accept_license = true; };
  sdk = pkgs.androidenv.androidPkgs_9_0.androidsdk;
in
  pkgs.mkShell {
    name = "shell";
    buildInputs = [ pkgs.jdk pkgs.flutter sdk ];
    ANDROID_HOME = "${sdk}/libexec/android-sdk";
    ANDROID_JAVA_HOME="${pkgs.jdk.home}";
    JAVA_HOME="${pkgs.jdk.home}";
  }

```
1. `nix-shell`
2. `flutter create testit`
3. `cd testit & flutter build apk`

**Additional context**
It fails to execute `gen_snapshot`; which feels like a linker issue (often is with Nix)

```
$ /home/arian/.cache/flutter/artifacts/engine/android-arm64-profile/linux-x64/gen_snapshot 
bash: /home/arian/.cache/flutter/artifacts/engine/android-arm64-profile/linux-x64/gen_snapshot: No such file or directory
$ strace /home/arian/.cache/flutter/artifacts/engine/android-arm64-profile/linux-x64/gen_snapshot 
execve("/home/arian/.cache/flutter/artifacts/engine/android-arm64-profile/linux-x64/gen_snapshot", ["/home/arian/.cache/flutter/artif"...], 0x7fff6dc7bec0 /* 141 vars */) = -1 ENOENT (No such file or directory)
strace: exec: No such file or directory
+++ exited with 1 +++
```

but `ldd` looks fine:
```
$ ldd /home/arian/.cache/flutter/artifacts/engine/android-arm64-profile/linux-x64/gen_snapshot 
        linux-vdso.so.1 (0x00007ffdbeeba000)
        libdl.so.2 => /nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libdl.so.2 (0x00007fb830bdf000)
        libpthread.so.0 => /nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libpthread.so.0 (0x00007fb830bbe000)
        librt.so.1 => /nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/librt.so.1 (0x00007fb830bb4000)
        libm.so.6 => /nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libm.so.6 (0x00007fb830a73000)
        libc.so.6 => /nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib/libc.so.6 (0x00007fb8308b4000)
        /lib64/ld-linux-x86-64.so.2 => /nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib64/ld-linux-x86-64.so.2 (0x00007fb830be6000)
```


**Notify maintainers**
@babariviere 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95071
