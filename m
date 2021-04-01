From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter 1.22.4 -> 2.0.3, dart 2.10.5 -> 2.12.2
Date: Thu, 01 Apr 2021 06:17:24 +0000
Message-ID: <117116.c811673048@nixpkgs.nixlore.dev>
In-Reply-To: <117116@nixpkgs.nixlore.dev>
References: <117116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117116#issuecomment-811673048
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to run `flutter run` and `flutter build apk` on the provided branch (cf. attached flake).

PS: Github won't allow me to attach a file, so I've pasted it on the details section:
```
{
  inputs.nixpkgs.url = "github:kolaente/nixpkgs?ref=ba619289b62453a4957e540c109880d5d261ce36";

  outputs = { self, nixpkgs }: let
    systems = [ "x86_64-linux" "i686-linux" ];
    forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f (import nixpkgs {
      inherit system; overlays = [ self.overlay ];
      config.android_sdk.accept_license = true;
    }));
  in {
    overlay = final: prev: with final; {
      android = androidenv.composeAndroidPackages {
        platformVersions = [ "28" ];
        abiVersions = [ "x86_64" ];
        buildToolsVersions = [ "29.0.2" ];
      };
      emulator = androidenv.emulateApp {
        name = "emulator";
        enableGPU = true;
        platformVersion = "28";
        abiVersion = "x86_64";
      };
    };

    devShell = forAllSystems (pkgs: with pkgs; stdenv.mkDerivation {
      name = "android-env";
      ANDROID_HOME = "${android.androidsdk}/libexec/android-sdk";
      ANDROID_JAVA_HOME = "${jdk.home}";
      JAVA_HOME = "${jdk.home}";
      nativeBuildInputs = [ android.androidsdk emulator flutter ];
      allowSubstitutes = false;
    });

    # Export all packages from the overlay attribute.
    packages = forAllSystems (pkgs: with pkgs.lib;
      getAttrs (attrNames (self.overlay {} {})) pkgs
    );

    apps = forAllSystems (pkgs: with pkgs; {
      emulator.type = "app";
      emulator.program = "${emulator}/bin/run-test-emulator";
    });
  };
}
```
