From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv.composeAndroidPackages: failed to build ndk 23.0.7272597-rc3
Date: Tue, 15 Jun 2021 04:50:30 +0000
Message-ID: <126910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126910
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Missing build inputs in building `ndk-bundle-23.0.7272597-rc3`

**To Reproduce**
1. Create `shell.nix`:
```nix
{ pkgs ? import <nixpkgs> { config.android_sdk.accept_license = true; } }:
let
  cmakeVersion = "3.18.1";
  buildToolsVersion = "30.0.3";
  
  androidComposition = pkgs.androidenv.composeAndroidPackages {
    platformToolsVersion = "31.0.2";
    buildToolsVersions = [ buildToolsVersion ];
    platformVersions = [ "30" ];
    abiVersions = [ "arm64-v8a" ];
    cmakeVersions = [ cmakeVersion ];
    includeNDK = true;
    ndkVersion = "23.0.7272597-rc3";
  };
in
pkgs.mkShell rec {
  buildInputs = with pkgs; [
    androidComposition.androidsdk
    glibc
  ];
  ANDROID_SDK_ROOT = "${androidComposition.androidsdk}/libexec/android-sdk";
  ANDROID_NDK_ROOT = "${ANDROID_SDK_ROOT}/ndk-bundle";

  GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidComposition.androidsdk}/libexec/android-sdk/build-tools/${buildToolsVersion}/aapt2";
  shellHook = ''
    export PATH="$ANDROID_SDK_ROOT/cmake/${cmakeVersion}/bin:$PATH"
  '';
}
```
2. Enter it with `nix-shell`
3. `patchelf` error:
```
error: builder for '/nix/store/r2nla5kh56hly2x35sqyqqaas2irskx2-ndk-bundle-23.0.7272597-rc3.drv' failed with exit code 1;
       last 10 log lines:
       > searching for dependencies of toolchains/llvm/prebuilt/linux-x86_64/lib64/libedit.so.0
       >   libncurses.so.6 -> found: /nix/store/8jjwgw5w5lgg8pfflppcqf98vpfy28ic-ndk-bundle-23.0.7272597-rc3/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/lib64/libncurses.so.6
       > setting RPATH to: /nix/store/8jjwgw5w5lgg8pfflppcqf98vpfy28ic-ndk-bundle-23.0.7272597-rc3/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/lib64
       > searching for dependencies of toolchains/llvm/prebuilt/linux-x86_64/lib64/libclang.so.12git
       >   libz.so.1 -> found: /nix/store/65ys3k6gn2s27apky0a0la7wryg3az9q-zlib-1.2.11/lib/libz.so.1
       >   libc++.so.1 -> found: /nix/store/8jjwgw5w5lgg8pfflppcqf98vpfy28ic-ndk-bundle-23.0.7272597-rc3/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/lib64/libc++.so.1
       > setting RPATH to: /nix/store/65ys3k6gn2s27apky0a0la7wryg3az9q-zlib-1.2.11/lib:/nix/store/8jjwgw5w5lgg8pfflppcqf98vpfy28ic-ndk-bundle-23.0.7272597-rc3/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/lib64
       > searching for dependencies of toolchains/llvm/prebuilt/linux-x86_64/lib64/libncurses.so.6
       > autoPatchelfHook could not satisfy dependency libpython3.9.so.1.0 wanted by toolchains/llvm/prebuilt/linux-x86_64/lib64/liblldb.so.12.0.4git
       > Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true
       For full logs, run 'nix log /nix/store/r2nla5kh56hly2x35sqyqqaas2irskx2-ndk-bundle-23.0.7272597-rc3.drv'.
error: 1 dependencies of derivation '/nix/store/m63pa6i60a8d45d8dlzx9hjg5g8a6f7v-androidsdk.drv' failed to build

```
**Expected behavior**
Successfully enter the shell with Android SDK and NDK setup

**Notify maintainers**

@numinit
@svanderburg

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.11.20210528.540dccb (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(berberman): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/2jsqpnqjbw7ghyzcb7h5vnpw8hmdljyz-49d2fsjglqa57cca9cwqy1rzgxcanjjl-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - androidenv.composeAndroidPackages
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126910
