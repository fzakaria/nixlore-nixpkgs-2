From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `androidenv.emulateApp` does not install required package
Date: Sat, 11 Oct 2025 10:14:12 +0000
Message-ID: <187853.c3393138422@nixpkgs.nixlore.dev>
In-Reply-To: <187853@nixpkgs.nixlore.dev>
References: <187853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187853#issuecomment-3393138422
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@l0b0 oh! thanks for teaching me about `apkeep`!
This error message is cryptic but AFAIU it means that there's no entry in 
[pkgs/development/mobile/androidenv/repo.json](https://github.com/NixOS/nixpkgs/blob/c5199632e08b0d881ed783d287ac177c7a1b0830/pkgs/development/mobile/androidenv/repo.json#L9554)
for the given `platformVersion`, `abiVersion` (defaults to `x86`, not `x86_64`) and `systemImageType`.

I've not tried the exact pinned `nixpkgs` and settings you used because it would consume too much of my Internet bandwidth, but this worked for me, note the `abiVersion = "x86_64"`:
```
let
  pkgs = import
    (
      fetchTarball {
        name = "25.11";
        url = "https://github.com/NixOS/nixpkgs/archive/9cb344e96d5b6918e94e1bca2d9f3ea1e9615545.tar.gz";
        sha256 = "sha256:0q43871m2fpm4bq43r4vfjwdp6d7kj2pr6x3s2bpl9zjnv84zac0";
      })
    {
      config.android_sdk.accept_license = true;
      config.allowUnfree = true;
    };
in
pkgs.androidenv.emulateApp {
  name = "MobilePASS";
  abiVersion = "x86_64";
  systemImageType = "google_apis_playstore";
  platformVersion = "34";
  androidEmulatorFlags = "-gpu guest";
  app = ./securecomputing.devices.android.controller.apk;
  package = "securecomputing.devices.android.controller";
  activity = ".AndroidToken";
}
```
