From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: refactor to allow use of cuda, and prepare for python integration
Date: Tue, 14 Jul 2020 03:36:45 +0000
Message-ID: <92997.rc454079049@nixpkgs.nixlore.dev>
In-Reply-To: <92997.rc453842459@nixpkgs.nixlore.dev>
References: <92997@nixpkgs.nixlore.dev> <92997.rc453842459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92997#discussion_r454079049
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -1,4 +1,9 @@
> -{ stdenv, fetchFromGitHub, cmake, libusb1, ninja, pkgconfig }:
> +{ stdenv, config, lib, fetchFromGitHub, cmake, libusb1, ninja, pkgconfig
> +, cudaSupport ? config.cudaSupport or false, cudatoolkit
> +, enablePython ? false, pythonPackages }:

in fact it should compile a python module, so it should basically call buildPythonPackage, except that the job is done by their cmake process instead of a setup.py file
