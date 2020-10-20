From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should dart and cache be made available when installing Flutter?
Date: Tue, 20 Oct 2020 11:30:30 +0000
Message-ID: <98405.c712785071@nixpkgs.nixlore.dev>
In-Reply-To: <98405@nixpkgs.nixlore.dev>
References: <98405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98405#issuecomment-712785071
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A dirty little workaround until the PR makes it to unstable, if you want to use [niv](https://github.com/nmattia/niv) (which I picked up from https://github.com/babariviere/flutter-nix-hello-world):
add ericdallo's PR branch to niv:
`niv add ericdallo/nixpkgs -n nixpkgs-flutter -b add-dart-to-flutter`
and then use nixpkgs-flutter.flutter.stable in your shell.nix:
```nix
{ sources ? import ./nix/sources.nix }:

let
  pkgs = import sources.nixpkgs { config.android_sdk.accept_license = true;};
  flPkg = import sources.nixpkgs-flutter {};
  android = pkgs.callPackage ./nix/android.nix { };
in pkgs.mkShell {
  buildInputs = with pkgs; [
    # from pkgs
    flPkg.flutter.stable
    flutter
    jdk
    niv
    dart
    #from ./nix/*
    android.platform-tools ];

  ANDROID_HOME = "${android.androidsdk}/libexec/android-sdk";
  JAVA_HOME = pkgs.jdk;
  ANDROID_AVD_HOME = (toString ./.) + "/.android/avd";
}
```
