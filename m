From: "jmorag" <jmorag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Fri, 13 Nov 2020 14:32:50 +0000
Message-ID: <89775.c726797272@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-726797272
X-GitHub-Login: jmorag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jmorag Try the latest commit. I found a bug in the generator script that was messing up the emulator repo JSON, and compose-android-packages.nix hadn't been updated with the latest available version. With the latest changes, your shell.nix works.

Thanks, that seems to have made some progress. I think there's a similar problem with systemImageTypes and platformVersions now. The update shell.nix
```nix
let
  nixpkgs = (import <nixpkgs> { }).fetchFromGitHub {
    name = "numinit-android-pr-rebase";
    owner = "numinit";
    repo = "nixpkgs";
    rev = "10d320878793f52a84d6cab98066b961f4760e28";
    sha256 = "0d4n6yfb5fg82rmrnl9r43h9msy8rjpmk9din246szl73qbl4xyn";
  };
in with import nixpkgs { config.android_sdk.accept_license = true; };
let
  androidComposition = androidenv.composeAndroidPackages {
    toolsVersion = "26.1.1";
    includeEmulator = true;
    includeSources = false;
    includeSystemImages = true;
    systemImageTypes = [ "default" ];
    abiVersions = [ "x86_64" ];
    includeNDK = true;
    platformVersions = [ "28" ];
    ndkVersion = "21.3.6528147";
    useGoogleAPIs = true;
    useGoogleTVAddOns = false;
    includeExtras = [ "extras;google;gcm" ];
  };
in
pkgs.mkShell {
  buildInputs = with pkgs; [
    glibc_multi
    androidComposition.androidsdk
    openssl
  ];
  ANDROID_HOME = "${androidComposition.androidsdk}/libexec/android-sdk";
  GRADLE_OPTS =
    "-Dorg.gradle.project.android.aapt2FromMavenOverride=$ANDROID_HOME/build-tools/28.0.3/aapt2";
}
```
now fails with
```
error: while evaluating the attribute 'ANDROID_HOME' of the derivation 'nix-shell' at /nix/store/ppkiazgvf15d92hhhnb6l3z6drii51qa-numinit-android-pr-rebase/pkgs/build-support/mkshell/default.nix:28:3:
while evaluating the attribute 'installPhase' of the derivation 'androidsdk' at /nix/store/ppkiazgvf15d92hhhnb6l3z6drii51qa-numinit-android-pr-rebase/pkgs/development/mobile/androidenv/tools/26.nix:4:3:
while evaluating 'optionalString' at /nix/store/ppkiazgvf15d92hhhnb6l3z6drii51qa-numinit-android-pr-rebase/lib/strings.nix:180:5, called from /nix/store/ppkiazgvf15d92hhhnb6l3z6drii51qa-numinit-android-pr-rebase/pkgs/development/mobile/androidenv/compose-android-packages.nix:256:9:
while evaluating 'concatMapStrings' at /nix/store/ppkiazgvf15d92hhhnb6l3z6drii51qa-numinit-android-pr-rebase/lib/strings.nix:31:25, called from /nix/store/ppkiazgvf15d92hhhnb6l3z6drii51qa-numinit-android-pr-rebase/pkgs/development/mobile/androidenv/compose-android-packages.nix:258:11:
while evaluating anonymous function at /nix/store/ppkiazgvf15d92hhhnb6l3z6drii51qa-numinit-android-pr-rebase/pkgs/development/mobile/androidenv/compose-android-packages.nix:258:33, called from undefined position:
while evaluating the derivation attribute 'name' at /nix/store/ppkiazgvf15d92hhhnb6l3z6drii51qa-numinit-android-pr-rebase/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'pname' at /nix/store/ppkiazgvf15d92hhhnb6l3z6drii51qa-numinit-android-pr-rebase/pkgs/development/mobile/androidenv/deploy-androidpackage.nix:8:3:
while evaluating the attribute '"28".default.x86_64' at undefined position:
attribute 'default' missing, at /nix/store/ppkiazgvf15d92hhhnb6l3z6drii51qa-numinit-android-pr-rebase/pkgs/development/mobile/androidenv/compose-android-packages.nix:162:21
```
There doesn't seem to be a default platformVersion in `composeAndroidPackages`. Do you know of a semi-recent one that works?
