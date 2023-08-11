From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: androidenv with option "composeAndroidPackages.cmdLineToolsVersion = "10.0-rc04""
Date: Fri, 11 Aug 2023 15:30:04 +0000
Message-ID: <247436.c1674976858@nixpkgs.nixlore.dev>
In-Reply-To: <247436@nixpkgs.nixlore.dev>
References: <247436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247436#issuecomment-1674976858
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can try something like
```
{
description = "Android Development";
inputs = {
  nixpkgs.url = "github:hadilq/nixpkgs/androidenv-fix-cmdline-beta-version";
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
      buildToolsVersion = "30.0.3";
      androidComposition = pkgs.androidenv.composeAndroidPackages {
        cmdLineToolsVersion = "10.0-rc04";
        toolsVersion = "26.1.1";
        platformToolsVersion = "33.0.3";
        buildToolsVersions = [ "30.0.3" ];
        includeEmulator = true;
        emulatorVersion = "31.3.10";
        platformVersions = [ "31" ];
        includeSources = false;
        includeSystemImages = true;
        systemImageTypes = [ "google_apis_playstore" ];
        abiVersions = [ "x86_64" ];
        cmakeVersions = [ "3.10.2" ];
        includeNDK = false;
        ndkVersions = [];
        useGoogleAPIs = true;
        useGoogleTVAddOns = false;
        includeExtras = [
          "extras;google;gcm"
        ];
      };

      androidSdk = androidComposition.androidsdk;
    in
    {
      devShell =
        with pkgs; mkShell rec {
          ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
          LD_LIBRARY_PATH="${pkgs.libglvnd}/lib";
          buildInputs = [
            androidSdk
            jdk11
            android-studio
          ];
        };
    });
}
```
or even you can clone the repository and follow the [README](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/androidenv/README.md#how-to-run-tests) file to run the tests.
