From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Picamera2
Date: Fri, 05 Sep 2025 23:27:03 +0000
Message-ID: <230426.c3260027848@nixpkgs.nixlore.dev>
In-Reply-To: <230426@nixpkgs.nixlore.dev>
References: <230426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230426#issuecomment-3260027848
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ lib, pkgs, stdenv, python3Packages, fetchFromGitHub, fetchurl, fetchPypi, libcamera, libjpeg_turbo }:
python3Packages.buildPythonPackage rec {
  pname = "picamera2";
  version = "0.3.30";
  src = fetchFromGitHub {
    inherit pname version;
    owner = "raspberrypi";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-DRhTBqEaDIriOvRgOQxuu0+0FdCpTTJ3DaTNLRIwgDE=";
  };
  pyproject = true;
  build-system = [ python3Packages.setuptools ];
  propagatedBuildInputs = with python3Packages; [
    numpy
    opencv-python
    libcamera
    pillow
    pyqt5
    kmsxx
    (buildPythonPackage rec {
      pname = "pidng";
      version = "4.0.9";
      pyproject = true;
      src = fetchPypi {
        inherit pname version;
        sha256 = "sha256-Vg6wCAhvinFf2eGrmYgXp9TIUAp/Fhuc5q9asnUB+Cw=";
      };
      buildInputs = [numpy];
      build-system = [ setuptools ];
      doCheck = false;
     })
    (buildPythonPackage rec {
      pname = "simplejpeg";
      version = "1.8.2";
      pyproject = true;
      dontUseCmakeConfigure = true;
      src = pkgs.fetchFromGitHub {
        owner = "jfolz";
        repo = pname;
        rev = "c6051d5984987bc2a7f476778cde339a87711412";
        sha256 = "sha256-SsDSJUUJQ5MjbOBNwVye4mn8yHBWvV9h0EYzTo4hGRc=";
      };
      build-system = [ setuptools ];
      propagatedBuildInputs = [ numpy libjpeg_turbo ];
      nativeBuildInputs = [cython setuptools wheel pkgs.cmake];
      patches = [
        (pkgs.fetchpatch {
          url = "https://github.com/jfolz/simplejpeg/compare/master...adminy:simplejpeg:patch-2.patch";
          sha256 = "sha256-DyhNZJ0QBxjJoT2PxGjnMzv4Kqf8sQ/71h3MsPI8F4o=";
        })
      ];
      doCheck = false;
     })
    (buildPythonPackage rec {
      pname = "videodev2";
      version = "0.0.4";
      pyproject = true;
      src = pkgs.fetchPypi {
        inherit pname version;
        sha256 = "sha256-w0unBJHRSMI6CMus2O+r60E8/1uqlDp1SKxKvR6xnio=";
      };
      build-system = [ setuptools ];
      nativeBuildInputs = [ setuptools wheel ];
      doCheck = false;
    })

    piexif
    (python-prctl.overrideAttrs (old: {
      doCheck = false;
      doInstallCheck = false;
    }))
    av
    libarchive-c
    tqdm
    jsonschema

  ];
  doCheck = false;
}
```
