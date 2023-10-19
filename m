From: "darichey" <darichey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault running Android emulator provided by androidenv.composeAndroidPackages
Date: Thu, 19 Oct 2023 06:04:05 +0000
Message-ID: <219745.c1770119585@nixpkgs.nixlore.dev>
In-Reply-To: <219745@nixpkgs.nixlore.dev>
References: <219745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219745#issuecomment-1770119585
X-GitHub-Login: darichey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>LD_LIBRARY_PATH="${pkgs.libglvnd}/lib";
> ```
This worked for me!

My working flake:
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = {
            android_sdk.accept_license = true;
            allowUnfree = true;
          };
        };
        androidComposition = pkgs.androidenv.composeAndroidPackages {
          cmdLineToolsVersion = "11.0";
          toolsVersion = "26.1.1";
          platformToolsVersion = "34.0.4";
          buildToolsVersions = [ "34.0.0" ];
          includeEmulator = true;
          emulatorVersion = "32.1.14";
          platformVersions = [ "34" ];
          includeSources = false;
          includeSystemImages = true;
          systemImageTypes = [ "google_apis_playstore" ];
          abiVersions = [ "x86_64" ];
          cmakeVersions = [ ];
          includeNDK = false;
          useGoogleAPIs = false;
          useGoogleTVAddOns = false;
          includeExtras = [];
          extraLicenses = [
            "android-sdk-preview-license"
            "android-googletv-license"
            "android-sdk-arm-dbt-license"
            "google-gdk-license"
            "intel-android-extra-license"
            "intel-android-sysimage-license"
            "mips-android-sysimage-license"
          ];
        };
        androidsdk = androidComposition.androidsdk;
      in
      with pkgs;
      {
        devShells.default = mkShell {
          buildInputs = [
            androidsdk
            flutter
            jdk17
          ];
          ANDROID_SDK_ROOT = "${androidsdk}/libexec/android-sdk";
          LD_LIBRARY_PATH="${pkgs.libglvnd}/lib";
        };
      }
    );
}
```
Running X on an RX 6950XT and a Ryzen 5 3600 with KVM enabled.
