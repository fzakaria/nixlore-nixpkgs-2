From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nrfutil: 5.2 -> 6.1, pc-ble-driver-py: 0.11.4 -> 0.14.2, py-ble-driver: init at 4.1.1
Date: Mon, 13 Jul 2020 21:23:20 +0000
Message-ID: <93063.rc453941367@nixpkgs.nixlore.dev>
In-Reply-To: <93063.rc453877458@nixpkgs.nixlore.dev>
References: <93063@nixpkgs.nixlore.dev> <93063.rc453877458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93063#discussion_r453941367
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pc-ble-driver-py/default.nix b/pkgs/development/python-modules/pc-ble-driver-py/default.nix
> @@ -1,45 +1,24 @@
> -{ stdenv, buildPythonPackage, fetchpatch, fetchFromGitHub,
> -  python, cmake, git, swig, boost, udev,
> -  setuptools, enum34, wrapt, future }:
> +{ stdenv, fetchFromGitHub, cmake, git, swig, boost, udev, pc-ble-driver, python37Packages }:
>  
> -buildPythonPackage rec {
> +with python37Packages; buildPythonPackage rec {

For applications it's fine to hardcode a python version.  It's only the libraries where you might want to use them with a different python version.

Please squash the "Don't depend on a fixed Python version" commit into the "nrfutil: ..." commit.
