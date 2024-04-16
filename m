From: "patmuk" <patmuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Tue, 16 Apr 2024 12:01:28 +0000
Message-ID: <243448.c2058923646@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2058923646
X-GitHub-Login: patmuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks, that worked!
I implemented it being called from a flake.nix, which is checking if the local flutter dir already exists, so the unzipping is not done every time (as I am using `direnv`).

For anyone needing it: My ,/nix/flutter-local.nix:
```
{ pkgs ? import <nixpkgs> { }, local_flutter_path }:
# Downloads flutter into a local directory (passed as local_flutter_path) and returns the bin path so the calling shellHook can set it to the PATH
rec {
  flutterSource-aarch64-darwin = pkgs.fetchurl {
    url = "https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/flutter_macos_arm64_3.19.5-stable.zip";
    hash = "sha256-HXHsHs2bzt9Xaqp6cUyK/S/Qk028jqCfSx3DF31HX/Q=";
  };

  unpack_flutter = pkgs.writeShellApplication {
    name = "unpack_flutter";
    runtimeInputs = with pkgs; [
      unzip
    ];

    text = ''
      flutter_local_dir=${local_flutter_path}
      flutter_bin_dir="$flutter_local_dir"/flutter/bin
      flutter_bin_file="$flutter_bin_dir"/flutter

      echo "flutter needs local installation? ..."

      if [ -f "$flutter_bin_file" ]; then
        echo "flutter is already installed locally in '$flutter_local_dir'"
      else
        echo "... installing flutter locally in '$flutter_local_dir'"
        unzip ${flutterSource-aarch64-darwin} -d "$flutter_local_dir"
      fi
    '';
  };
}
```
my flake.nix:
```
{
  description = "Flutter toolchain. Installs all tools needed for flutter, with versions pinned for this project. Rust's own tooling handles the rust toolchain.";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    android-nixpkgs.url = "github:tadfisher/android-nixpkgs";
  };

  outputs = { nixpkgs, flake-utils, android-nixpkgs, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = {
            allowUnfree = true;
            android_sdk = {
              accept_license = true;
            };
          };
        };
        androidCustomPackage = android-nixpkgs.sdk.${system} (
          sdkPkgs: with sdkPkgs; [
            cmdline-tools-latest
            build-tools-30-0-3
            build-tools-33-0-2
            build-tools-34-0-0
            platform-tools
            emulator
            #patcher-v4
            platforms-android-28
            platforms-android-29
            platforms-android-30
            platforms-android-31
            platforms-android-32
            platforms-android-33
            platforms-android-34
          ]
        );
        pinnedJDK = pkgs.jdk17;
        xcode_version = "15.3.0";
        flutter_rust_bridge_codegen = import ./nix/flutter_rust_bridge_codegen.nix {
          inherit pkgs;
        };
        local_flutter_path = "$PWD/.flutter-local";
        flutter-local = import ./nix/flutter-local.nix {
          inherit pkgs local_flutter_path;
        };
      in
      {
        devShells. default = pkgs.mkShell {
          name = "My-flutter-dev-shell";
          buildInputs = with pkgs; [
            cocoapods
            xcodes
            pinnedJDK
            androidCustomPackage
            flutter_rust_bridge_codegen
            darwin.apple_sdk.frameworks.CoreServices
            # list of frameworks: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
            # needed by cocapods for 'UIKit/UIKit.h' file not found
            # darwin.apple_sdk.frameworks.Foundation
            # darwin.apple_sdk.frameworks.CoreGraphics
            # darwin.apple_sdk.frameworks.SystemConfiguration
          ];
          shellHook = ''
            # installs flutter locally, if not there already
            ${flutter-local.unpack_flutter}/bin/unpack_flutter
            export PATH="${local_flutter_path}/flutter/bin:$PATH"
            # installs or checks for the right xcode version
            echo "installing xcode ${xcode_version}"
            xcodes install ${xcode_version} --experimental-unxip
            xcodes select ${xcode_version}
            #  GRADLE_USER_HOME=$HOME/gradle-user-home
            #  GRADLE_HOME=$HOME/gradle-home
          '';
          JAVA_HOME = pinnedJDK;
          # ANDROID_HOME = "${androidCustomPackage}/share/android-sdk";
          # ANDROID_SDK_HOME = "${androidCustomPackage}/share/android-sdk";
          # GRADLE_USER_HOME = "/home/admin0101/.gradle";
          # GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidCustomPackage}/share/android-sdk/build-tools/34.0.0/aapt2";
        };
      }
    );
}
```
