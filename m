From: "bohendo" <bohendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Picamera2
Date: Fri, 06 Sep 2024 21:41:53 +0000
Message-ID: <230426.c2334848532@nixpkgs.nixlore.dev>
In-Reply-To: <230426@nixpkgs.nixlore.dev>
References: <230426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230426#issuecomment-2334848532
X-GitHub-Login: bohendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Care to share what you have so far @Faeranne? I've already done some tinkering and am willing to do more to get picamera2 on nixos. Here's my (broken) attempt at a picamera2.nix:
```nix
{ config, lib, pkgs, modulesPath, ... }: with lib;
let
  pyVersion = "python311";
  python = pkgs.${pyVersion};
  pyPkgs = pkgs.${pyVersion + "Packages"};
  skipTests = { doCheck = false; checkPhase = "true"; checkInputs = []; };

  # compiles fine (I think) but tests are broken
  python-prctl = pyPkgs.python-prctl.overridePythonAttrs (old: skipTests);

  libcamera-py = pkgs.libcamera.overrideAttrs (oldAttrs: {
    mesonFlags = (oldAttrs.mesonFlags or []) ++ [ "-Dpycamera=enabled" ];
    postPatch = ''
      patchShebangs src/py/ utils/
    '';
    buildInputs = (oldAttrs.buildInputs or []) ++ [
      python pyPkgs.pybind11
    ];
    nativeBuildInputs = (oldAttrs.nativeBuildInputs or []) ++ [
      pyPkgs.pip pyPkgs.setuptools pkgs.makeWrapper
    ];
    preBuild = (oldAttrs.preBuild or "") + ''
      export MESON_BUILD_ROOT=$PWD
      export PATH="${python}/bin:$PATH"
    '';
  });

  v4l2-python3 = pyPkgs.buildPythonPackage rec {
    pname = "v4l2-python3";
    version = "0.3.5";
    format = "setuptools";
    doCheck = false;
    src = pyPkgs.fetchPypi {
      inherit pname version;
      sha256 = "sha256-5+JHOcGBbWSoKSm4F4GtpOVkCXQVejlYWtLgLf2xAv0=";
    };
    buildInputs = with pkgs; [ libv4l v4l-utils ];
  };

  # Broken :(
  simplejpeg = pyPkgs.buildPythonPackage rec {
    pname = "simplejpeg";
    version = "1.7.6";
    format = "pyproject";
    doCheck = false;
    src = pyPkgs.fetchPypi {
      inherit pname version;
      sha256 = "sha256-iepHhOqgnt0RsMre2cQDJsSHK6kjL/FwXVtzJJLnrKg=";
    };
    buildInputs = [ pkgs.libjpeg ];
    nativeBuildInputs = [
      pkgs.cmake pkgs.gnumake pyPkgs.cmake
      pyPkgs.cython pyPkgs.wheel pyPkgs.setuptools
    ];
    propagatedBuildInputs = [ pyPkgs.numpy ];
  };

  PiDNG = pyPkgs.buildPythonPackage rec {
    pname = "pidng";
    version = "4.0.9";
    format = "setuptools";
    doCheck = false;
    src = pyPkgs.fetchPypi {
      inherit pname version;
      sha256 = "sha256-Vg6wCAhvinFf2eGrmYgXp9TIUAp/Fhuc5q9asnUB+Cw=";
    };
  };

  picamera2 = pyPkgs.buildPythonPackage rec {
    pname = "picamera2";
    version = "0.3.18";
    format = "setuptools";
    doCheck = false;
    src = pyPkgs.fetchPypi {
      inherit pname version;
      sha256 = "sha256-WONtPlLO0MiBSxrLH93pW87CHKtkqJ7/SlsOQF+CIP0=";
    };
    propagatedBuildInputs = [
      # from nixpkgs
      pyPkgs.setuptools pyPkgs.av pyPkgs.piexif pyPkgs.numpy pyPkgs.pillow
      # custom
      PiDNG python-prctl simplejpeg
      # bindings
      libcamera-py v4l2-python3 (pyPkgs.toPythonModule libcamera-py)
    ];
  };
in
  (python.withPackages (ps: with ps; [
    matplotlib numpy pillow pyopengl v4l2-python3 pyqt5 setuptools
    libcamera-py (toPythonModule libcamera-py) picamera2
  ]))
```
