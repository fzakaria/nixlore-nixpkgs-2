From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: refactor to allow use of cuda, and prepare for python integration
Date: Mon, 13 Jul 2020 18:20:50 +0000
Message-ID: <92997.rc453842459@nixpkgs.nixlore.dev>
In-Reply-To: <92997.patch.7841a59a8bfa@nixpkgs.nixlore.dev>
References: <92997@nixpkgs.nixlore.dev> <92997.patch.7841a59a8bfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92997#discussion_r453842459
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -1,4 +1,9 @@
> -{ stdenv, fetchFromGitHub, cmake, libusb1, ninja, pkgconfig }:
> +{ stdenv, config, lib, fetchFromGitHub, cmake, libusb1, ninja, pkgconfig
> +, cudaSupport ? config.cudaSupport or false, cudatoolkit
> +, enablePython ? false, pythonPackages }:

looks like you don't care so much for the packageset, as much as python
```suggestion
, enablePython ? false, python }:
```
