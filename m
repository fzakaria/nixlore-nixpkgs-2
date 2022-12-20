From: "rbozan" <rbozan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apktool fails to build due to androidenv/build-tools failing
Date: Tue, 20 Dec 2022 08:43:12 +0000
Message-ID: <206678.c1359013683@nixpkgs.nixlore.dev>
In-Reply-To: <206678@nixpkgs.nixlore.dev>
References: <206678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206678#issuecomment-1359013683
X-GitHub-Login: rbozan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious, what seems to be the fix for the end user in this case? Because I updated to the latest nixpkgs but somehow it still gives the error like the one in the bug report. I assume because it hasn't been built yet or something? 

For example:

```nix
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
  };
```

`nix flake update` reports:
```
warning: updating lock file '(...)/flake.lock':
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/bb31220cca6d044baa6dc2715b07497a2a7c4bc7' (2022-12-19)
  → 'github:nixos/nixpkgs/3014c6792181eba45af6d6e282bb5819044c4367' (2022-12-20)
```

but I'm still getting:
```
error: Function called without required argument "os" at /nix/store/xz8h74grl5ly21nr5rp7w7zyjh7frv8x-source/pkgs/development/mobile/androidenv/tools.nix:1, did you mean "es", "o" or "oh"?
```

Even if I'm more specific (it's the commit which @jakobkukla specified): 

```
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/3014c6792181eba45af6d6e282bb5819044c4367' (2022-12-20)
  → 'github:nixos/nixpkgs/1eddd85b2e3c923bbb0972599625eb239132b60a' (2022-12-17)
```

I'm still getting the error.

The flake:
```nix
# Run it with `nix develop` with flakes enabled. A shell opens where you can use the usual commands.
{
  description = "Android app flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/1eddd85b2e3c923bbb0972599625eb239132b60a";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem
      (system:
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
            platformToolsVersion = "33.0.2";
            includeEmulator = false;
            emulatorVersion = "31.3.9";
            platformVersions = [ "33" ];
            buildToolsVersions = [ buildToolsVersions ];
            includeSystemImages = false;
            systemImageTypes = [ "google_apis_playstore" ];
            abiVersions = [ "armeabi-v7a" "arm64-v8a" ];
            useGoogleAPIs = false;
            includeExtras = [
              "extras;google;gcm"
            ];
          };
        in
        {
          devShells.default = pkgs.mkShell {
            name = "android-sdk-env";
            nativeBuildInputs = with pkgs; [
              # Development
              # android-studio
              # adb

              # Building the app
              jdk11
              nodejs
              yarn

              androidComposition.androidsdk
            ];

            ANDROID_SDK_ROOT = "${androidComposition.androidsdk}/libexec/android-sdk";
            GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidComposition.androidsdk}/libexec/android-sdk/build-tools/${buildToolsVersions}/aapt2";
          };
        }
      );
}

```
