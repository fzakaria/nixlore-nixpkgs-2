From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Fri, 15 Apr 2022 23:24:29 +0000
Message-ID: <153255.rc851553983@nixpkgs.nixlore.dev>
In-Reply-To: <153255.rc798058974@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev> <153255.rc798058974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#discussion_r851553983
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opencv-python/default.nix b/pkgs/development/python-modules/opencv-python/default.nix
> @@ -0,0 +1,17 @@
> +{ lib, buildPythonPackage, opencv4, isHeadless ? false, isContrib ? false }:
> +
> +#TODO: check whether opencv is built with contrib extensions and is not truly headless
> +buildPythonPackage {
> +  inherit (opencv4) version meta;
> +  pname = "opencv${lib.optionalString isContrib "-contrib"}-python${lib.optionalString isHeadless "-headless"}";
> +  src = ./.;

Ok added the flag, now it errors with 
```
; nix build .#python310Packages.fake-background-webcam
def-matcher: command not found
warning: Git tree '/home/me/src/nixpkgs' is dirty
warning: binary cache 'http://127.0.0.1:12304' is for Nix stores with prefix 'Nix::Store::getStoreDir', not '/nix/store'
error: builder for '/nix/store/09vg9km9r4cy4s7lq4sn5xgyk0q88dlg-python3.10-opencv-contrib-python-4.5.4.drv' failed with exit code 1;
       last 10 log lines:
       > source root is opencv-python
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file opencv-python/setup.cfg
       > patching sources
       > default.nix  opencv-python.py  pyproject.toml  setup.cfg
       > configuring
       > no configure script, doing nothing
       > installing
       > Executing pipInstallPhase
       > /build/opencv-python/dist /build/opencv-python
       > ERROR: You must give at least one requirement to install (see "pip help install")
       For full logs, run 'nix log /nix/store/09vg9km9r4cy4s7lq4sn5xgyk0q88dlg-python3.10-opencv-contrib-python-4.5.4.drv'.
error: 1 dependencies of derivation '/nix/store/xng0dq225s1x2am1jks5x2c3p0rf29sj-fake-background-webcam-unstable-2021-11-28.drv' failed to build
```
