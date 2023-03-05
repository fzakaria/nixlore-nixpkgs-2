From: "mzabani" <mzabani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Segmentation fault running Android emulator provided by androidenv.composeAndroidPackages
Date: Sun, 05 Mar 2023 21:02:14 +0000
Message-ID: <219745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219745
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Segmentation fault when launching Android emulator provided by `androidenv.composeAndroidPackages` environment from command line.

### Steps To Reproduce
1. Use the following flake.nix:
```
{
  description = "Android app flake";

  inputs = {
    nixpkgs.url =
      "github:NixOS/nixpkgs/3a166f1b131d2ca49d99fe716fd1ce898bd58f03";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          system = system;
          config = {
            android_sdk.accept_license = true;
            allowUnfree = true;
          };
        };

        buildToolsVersions = "33.0.1";
        androidComposition = pkgs.androidenv.composeAndroidPackages {
          toolsVersion = "26.1.1";
          platformToolsVersion = "33.0.3";
          includeEmulator = true;
          emulatorVersion = "31.3.14";
          platformVersions = [ "33" ];
          buildToolsVersions = [ buildToolsVersions ];
          includeSystemImages = true;
          systemImageTypes = [ "google_apis_playstore" ];
          abiVersions = [ "x86_64" ];
          useGoogleAPIs = false;
          includeExtras = [ "extras;google;gcm" ];
        };
      in {
        devShells.default = pkgs.mkShell {
          name = "android-sdk-env";
          nativeBuildInputs = with pkgs; [
            # Development
            # android-studio
            # libcxx

            # Building the app
            # jdk11
            nodejs-18_x
            apksigner
            apktool
            # yarn

            androidComposition.androidsdk

            # Sniffing
            mitmproxy
          ];

          shellHook = ''
            export PATH="$PATH:$ANDROID_SDK_ROOT/build-tools/${buildToolsVersions}"
            echo "To create an AVD, type":
            echo "avdmanager create avd -n cmdline-created-android -k \"system-images;android-33;google_apis_playstore;x86_64\""
            echo "---------------"
            echo "To launch it, type \"emulator -avd cmdline-created-android\""
          '';

          ANDROID_SDK_ROOT =
            "${androidComposition.androidsdk}/libexec/android-sdk";
          GRADLE_OPTS =
            "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidComposition.androidsdk}/libexec/android-sdk/build-tools/${buildToolsVersions}/aapt2";
        };
      });
}
```

3. Run `nix develop`
4. Create an AVD with `avdmanager create avd -n cmdline-created-android -k "system-images;android-33;google_apis_playstore;x86_64"` without a custom hardware profile.
5. Run the emulator with `emulator -avd cmdline-created-android` and wait for the segmentation fault.

### Expected behavior
I was expecting to see Android running inside the emulator without any errors.

### Additional context
The output of the emulator is:

```
$ emulator -avd cmdline-created-android
INFO    | Android emulator version 31.3.14.0 (build_id 9322596) (CL:N/A)
emulator: INFO: Found systemPath /nix/store/4rajkmxxg1zj6l2gbirqcamv6xhixl79-androidsdk/libexec/android-sdk/system-images/android-33/google_apis_playstore/x86_64/
INFO    | Duplicate loglines will be removed, if you wish to see each indiviudal line launch with the -log-nofilter flag.
WARNING | Failed to process .ini file /home/mzabani/.android/avd/cmdline-created-android.avd/quickbootChoice.ini for reading.
INFO    | Info: Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway. ((null):0, (null))

WARNING | cannot add library /nix/store/pqv3rgrv790myywlk8qlcrvf50h7mj3k-emulator-31.3.14/libexec/android-sdk/emulator/qemu/linux-x86_64/lib64/vulkan/libvulkan.so: failed
INFO    | added library /nix/store/pqv3rgrv790myywlk8qlcrvf50h7mj3k-emulator-31.3.14/libexec/android-sdk/emulator/lib64/vulkan/libvulkan.so
ERROR   | Failed to create Vulkan instance.
queryCoreProfileSupport: swap interval not found
INFO    | configAndStartRenderer: setting vsync to 60 hz
INFO    | Sending adb public key [QAAAAE0enzV7taD8JBIJc6j/jlnaG8Cujycx4me8YNmz37zJqYxnlg08hHqeUgDKDS0CL3ZARx/BT6cLxlhZ2KfaZnNMMg3GKPaA3PZLNHr7rVnW04tCEhUpY8gxrUAlcs97bVIMwpnessZRfbBBFUxyhgqRlpyfpcj3IvPe16M6mXxdio6J/f1JrzkPEfuqjfKsYR7ycgjpxTFtydtY2JQiE4ID2QqIcy4G4WRNZeyrHb36mjhjCOexB8Xd0mpZd4ZWbM9j7KIieAbLtCnqzgDuQD9AerhWdb27159IrZR9kTythbJpZ7ZgJnVQ51U8xkKDt2GgAiFuYVRpDZR0BiUisCYLCPqiMgL2cU2eCy2e2W12dzzY/kVuw/jbUelB2XWuIOzoalwOBOe3i7FgmGF0J9sqKr+oxYsEt7s8s8b4DkRjC/FiXcemwNy2KC7Xm3Qpt8pEF5iktxkbLTQHBhve9iKuh3/8DpJpYyMKcOSvNZtlYsegwTaIcpak4IDMKBiviyZK9CiYIb/vA/dCIdFW5sPqgfW6T55A7l4EbCSM8T7UIYbd5SY3iD0x6mhWhDK5SgoV+j1vVWbGtKJ9UdnrIuEeACIFAuiPpBBqjgUicnrLTPwzR1bG5YUw453j+B+ujHaiHCnMgojslYBYL84LPIV0pfFmEDWjJRUWHrNhZDs+kk+EOgEAAQA= mzabani@unknown]
INFO    | injectedQemuChannel!
INFO    | Informing listeners of injection.
INFO    | Rootcanal has  been activated.
WARNING | *** No gRPC protection active, consider launching with the -grpc-use-jwt flag.***
INFO    | Started GRPC server at 127.0.0.1:8554, security: Local, auth: none
INFO    | Advertising in: /run/user/1001/avd/running/pid_14245.ini
INFO    | setDisplayConfigs w 320 h 640 dpiX 160 dpiY 160
ERROR   | Unable to connect to adb daemon on port: 5037
LLVM ERROR: Cannot select: intrinsic %llvm.x86.sse41.pblendvb
Segmentation fault (core dumped)
```

### Notify maintainers

Didn't know how to find a `meta.maintainers` list, so citing from recent git history of [this file](https://github.com/NixOS/nixpkgs/blame/master/pkgs/development/mobile/androidenv/compose-android-packages.nix):
@hadilq @jakobkukla @VergeDX @Artturin 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.15, NixOS, 23.05 (Stoat), 23.05.20230304.3a166f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219745
