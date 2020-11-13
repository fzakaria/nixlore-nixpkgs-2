From: "jmorag" <jmorag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Fri, 13 Nov 2020 04:14:26 +0000
Message-ID: <89775.c726496678@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-726496678
X-GitHub-Login: jmorag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to use this branch to build an android app with gradlew, but if I pass `includeEmulator = true` to `composeAndroidPackages`, I get
```
while evaluating the attribute 'installPhase' of the derivation 'androidsdk' at /nix/store/kglpdi9lqczjhxcazq743x89yrx4q4n3-numinit-android-pr/pkgs/development/mobile/androidenv/tools/26.nix:4:3:
while evaluating 'linkPlugin' at /nix/store/kglpdi9lqczjhxcazq743x89yrx4q4n3-numinit-android-pr/pkgs/development/mobile/androidenv/compose-android-packages.nix:218:16, called from /nix/store/kglpdi9lqczjhxcazq743x89yrx4q4n3-numinit-android-pr/pkgs/development/mobile/androidenv/compose-android-packages.nix:250:9:
while evaluating 'optionalString' at /nix/store/kglpdi9lqczjhxcazq743x89yrx4q4n3-numinit-android-pr/lib/strings.nix:180:5, called from /nix/store/kglpdi9lqczjhxcazq743x89yrx4q4n3-numinit-android-pr/pkgs/development/mobile/androidenv/compose-android-packages.nix:219:5:
while evaluating the derivation attribute 'name' at /nix/store/kglpdi9lqczjhxcazq743x89yrx4q4n3-numinit-android-pr/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the attribute 'pname' at /nix/store/kglpdi9lqczjhxcazq743x89yrx4q4n3-numinit-android-pr/pkgs/development/mobile/androidenv/deploy-androidpackage.nix:8:3:
while evaluating the attribute 'emulator."30.0.12".linux' at undefined position:
attribute '30.0.12' missing, at /nix/store/kglpdi9lqczjhxcazq743x89yrx4q4n3-numinit-android-pr/pkgs/development/mobile/androidenv/compose-android-packages.nix:141:15
```
the shell.nix I'm using is
```
let
  nixpkgs = (import <nixpkgs> { }).fetchFromGitHub {
    name = "numinit-android-pr";
    owner = "numinit";
    repo = "nixpkgs";
    rev = "94e099147e356ad6a6070a0b9f3758429cbf1f67";
    sha256 = "1h5f80my6w6dy8dgiqmaaw199x5kvxm38m528ip7kc7r22abm2c6";
  };
in with import nixpkgs { config.android_sdk.accept_license = true; };
let
  androidComposition = androidenv.composeAndroidPackages {
    toolsVersion = "26.1.1";
    includeEmulator = true;
    includeSystemImages = true;
    includeDocs = false;
    systemImageTypes = [ "default" ];
    abiVersions = [ "x86_64" ];
    includeNDK = true;
    # platforms = [ "28" ];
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
