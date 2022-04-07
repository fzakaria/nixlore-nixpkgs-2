From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter 2.10.1 : non functioning `flutter devices`
Date: Thu, 07 Apr 2022 16:52:58 +0000
Message-ID: <167735.c1091979471@nixpkgs.nixlore.dev>
In-Reply-To: <167735@nixpkgs.nixlore.dev>
References: <167735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167735#issuecomment-1091979471
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `shell.nix` looks like this:
```nix
{ pkgs ? import <nixpkgs> {}, pkgsUnstable ? import <nixos-unstable> { } }:

let
  android-nixpkgs = pkgs.callPackage <android-nixpkgs> { };

  android-sdk = android-nixpkgs.sdk (sdkPkgs: with sdkPkgs; [
    cmdline-tools-latest
    build-tools-32-0-0
    build-tools-31-0-0
    build-tools-30-0-3
    platform-tools
    platforms-android-31
    platforms-android-30
    system-images-android-30-default-x86-64
    emulator
  ]);

in
pkgs.mkShell {
  CHROME_EXECUTABLE = "${pkgs.google-chrome}/bin/google-chrome-stable";
  FLUTTER_SDK = "${pkgsUnstable.flutter.unwrapped}";

  buildInputs = [
    pkgsUnstable.android-studio
    pkgsUnstable.flutter
    pkgsUnstable.flutter.dart
    pkgsUnstable.jdk11_headless
    pkgsUnstable.nodePackages.firebase-tools
    android-sdk
  ];
}
```
