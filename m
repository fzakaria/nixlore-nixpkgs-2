From: "Steffen70" <Steffen70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Mon, 23 Sep 2024 07:59:20 +0000
Message-ID: <243448.c2367482377@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2367482377
X-GitHub-Login: Steffen70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the changes form the PR [#341470](https://github.com/NixOS/nixpkgs/pull/341470), and the issue seems to be resolved. I no longer encounter the artifacts error when building for iOS. Everything appears to be working as expected now. Thanks for the fix @phlip9

```nix
{
  description = "A Nix Flake for Flutter mobile development and fastlane CI/CD";

  inputs = {
    # Use the unstable channel for the latest packages
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # Stable channel for the latest NixOS release
    # nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-23.11";

    flake-utils.url = "github:numtide/flake-utils";

    # Custom powershell modules
    powershell_modules.url = "github:seventymx/powershell_modules";

    flutter-pr.url = "github:phlip9/nixpkgs/phlip9/flutter324-fix-ios-macos-devenv";
  };

  outputs = { self, nixpkgs, flake-utils, powershell_modules, ... }@inputs:
    flake-utils.lib.eachDefaultSystem (system:
      let
        unstable = import nixpkgs {
          inherit system;
          config = {
            android_sdk.accept_license = true;
            allowUnfree = true;
          };
        };

        pr = import inputs.flutter-pr {
          inherit system;
        };

        androidComposition = unstable.androidenv.composeAndroidPackages {
          # API levels for Android 13 and 14
          platformVersions = [ "31" "32" "33" "34" ];
          buildToolsVersions = [ "30.0.3" "33.0.0" "34.0.0" ];
          abiVersions = [ "x86_64" ];
          includeEmulator = true;
          includeSystemImages = true;
          systemImageTypes = [ "google_apis_playstore" ];
          includeExtras = [
            "extras;google;gcm"
          ];
        };

        # TODO: Make it work on Apple Silicon - Currently only works on x86_64-linux
        androidSdk = androidComposition.androidsdk;

        hostPlatform = unstable.stdenv.hostPlatform.system;

        appleInputs =
          if builtins.elem hostPlatform ["aarch64-darwin" "x86_64-darwin"] then [
            unstable.cocoapods
          ] else [ ];
      in
      {
        devShell = unstable.mkShellNoCC {
          buildInputs = [
            unstable.git
            androidSdk
            unstable.jdk17
            unstable.fastlane
            unstable.ruby
            unstable.powershell
            pr.flutter
          ] ++ appleInputs;
```

```terminal
PS /Users/dste/mac_workspace/spi_mobile_v3> which flutter
/nix/store/9mfb07abw5sh04mx22snmmr66mc5and6-flutter-wrapped-3.24.1-sdk-links/bin/flutter
PS /Users/dste/mac_workspace/spi_mobile_v3> flutter build ios --debug
Building mx.seventy.demo for device (ios)...
Automatically signing iOS for device deployment using specified development team in Xcode project
```
