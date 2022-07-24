From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Android NDK fails to build
Date: Sun, 24 Jul 2022 09:48:00 +0000
Message-ID: <182678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182678
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Starting with 5f1923d67e1ecdc2176f017d7d2008aa1c908baf it is not possible to build the android sdk with ndk included.
I tried varous ndk versions which have different failure messges:
- `22.1.7171670` fails with `The ndk-bundle layout has changed. The nix expressions have to be updated!`
- `24.0.8215888` fails with `ln: target 'ndk-bundle': No such file or directory`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the following `shell.nix` with `nix-shell shell.nix`:
```nix
{ pkgs ? import <nixpkgs> {
    config.allowUnfree = true;
    config.android_sdk.accept_license = true;
  }
}:
let
  androidComposition = pkgs.androidenv.composeAndroidPackages {
    toolsVersion = "26.1.1";
    platformToolsVersion = "33.0.2";
    buildToolsVersions = [ "32.0.0" ];
    includeEmulator = false;
    emulatorVersion = "31.3.7";
    platformVersions = [ "30" "31" "32" ];
    includeSources = false;
    includeSystemImages = false;
    systemImageTypes = [ "google_apis_playstore" ];
    abiVersions = [ "armeabi-v7a" "arm64-v8a" ];
    cmakeVersions = [ "3.10.2" ];
    includeNDK = true;
    ndkVersion = "24.0.8215888";
    # ndkVersion = "22.1.7171670";
    useGoogleAPIs = false;
    useGoogleTVAddOns = false;
    includeExtras = [ "extras;google;gcm" ];
  };
  androidSdk = androidComposition.androidsdk;
in
pkgs.mkShell rec {
  name = "android-shell";
  buildInputs = [ androidSdk ];

  ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
  ANDROID_NDK_ROOT = "${ANDROID_SDK_ROOT}/ndk-bundle";
}
```
### Expected behavior
Dropped into a nix-shell with androidsdk in `PATH`

### Notify maintainers
@Cloudef

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.26, NixOS, 22.05 (Quokka), 22.05.20220322.a26e954`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182678
