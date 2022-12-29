From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running android-studio within a FHS environment appears to change symlinks within the FHS environment
Date: Thu, 29 Dec 2022 21:24:09 +0000
Message-ID: <208282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208282
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running android-studio within a FHS environment appears to change symlinks within the FHS environment

### Steps To Reproduce
1. Enter a `nix-shell` using the following `shell.nix`
```shell.nix
let
  rust_overlay = import (builtins.fetchTarball "https://github.com/oxalica/rust-overlay/archive/master.tar.gz");
  pkgs = import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/abe6ea8ac11de69b7708ca9c70e8cd007600cd73.tar.gz) { overlays = [ rust_overlay ]; config.android_sdk.accept_license = true;};
  USER = if (builtins.getEnv "USER") != "" then builtins.getEnv "USER" else
  "ubuntu";
  androidComposition = pkgs.androidenv.composeAndroidPackages {
    toolsVersion = "26.1.1";
    platformToolsVersion = "33.0.2";
    buildToolsVersions = [ "28.0.3" "30.0.3" ];
    includeEmulator = false;
    emulatorVersion = "30.3.4";
    platformVersions = [ "28" "29" "30" ];
    includeSources = false;
    includeSystemImages = false;
    systemImageTypes = [ "google_apis_playstore" ];
    abiVersions = [ "armeabi-v7a" "arm64-v8a" ];
    cmakeVersions = [ "3.10.2" ];
    includeNDK = true;
    ndkVersions = ["20.0.5594570" "21.0.6113669"];
    useGoogleAPIs = false;
    useGoogleTVAddOns = false;
    includeExtras = [
      "extras;google;gcm"
    ];
  };
in
(pkgs.buildFHSUserEnv {
  name = "android-sdk-env";
  targetPkgs = pkgs: (with pkgs;
    [
      (rust-bin.stable."1.66.0".default.override {
        extensions = [ "rust-src" "llvm-tools-preview" "rust-std" ];
        targets = ["aarch64-linux-android" "armv7-linux-androideabi"];
      })
      androidComposition.androidsdk
      gcc
      android-studio
      jdk11
    ]);
  multiPkgs = pkgs: with pkgs; [
    zlib
  ];
  profile = ''
    export ANDROID_SDK_ROOT=${androidComposition.androidsdk}/libexec/android-sdk
    export NDK_HOME=$ANDROID_SDK_ROOT/ndk
  '';
  runScript = "bash";
}).env

```
2. Convince yourself that the `cargo` executable is present and functioning properly by running the following commands.
```console
$ cargo --version
cargo 1.66.0 (d65d197ad 2022-11-15)
```
```console
$ which cargo
/usr/bin/cargo
```
```console
$ ls -l /usr/bin/cargo
lrwxrwxrwx 1 nobody nogroup 80 Jan  1  1970 /usr/bin/cargo -> /nix/store/i1bgj0bv77ql9imxxakwmcyb2nhyclrg-android-sdk-env-usr-target/bin/cargo
```
3. Run `android-studio` to launch the `android-studio` IDE.
4. Within `android-studio` enter the terminal and run `which cargo`. See screenshot below.
![image](https://user-images.githubusercontent.com/18423154/210011580-3d6ca895-2fc3-453f-82a7-cdd1e566e462.png)
    > NOTE: Running `which cargo` indicates that `cargo` cannot be found.
5. Run `ls -l /usr/bin/cargo`. Notice the output,
```console
ls: cannot access '/usr/bin/cargo': No such file or directory
```
### Expected behavior
For the available binaries to be the same whether commands are issued from the console or the android-studio terminal.

### Notify maintainers

@alapshin
@primeos
@Galagora
@phunehehe

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 23.05 (Stoat), 23.05pre438362.e182da8622a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(demo): `"home-manager, nixos"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208282
