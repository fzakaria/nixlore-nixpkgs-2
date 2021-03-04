From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ldc: 1.24.0 -> 1.25.1 update (fixes broken) ldc and enable dub to build with alternative D compilers
Date: Thu, 04 Mar 2021 01:00:52 +0000
Message-ID: <115028.rc586929977@nixpkgs.nixlore.dev>
In-Reply-To: <115028.r603588121@nixpkgs.nixlore.dev>
References: <115028@nixpkgs.nixlore.dev> <115028.r603588121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115028#discussion_r586929977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
> @@ -1,4 +1,6 @@
> -{ lib, stdenv, fetchFromGitHub, curl, dmd, libevent, rsync }:
> +{ lib, stdenv, fetchFromGitHub, curl, libevent, rsync, ldc ? null, dcompiler ? ldc }:

How many dcompiler are there? If there are only two we should probably use a boolean flag or two. Also we should probably check against a list of known to work compilers with asserts instead of bash code. This tells us immediately if the build fails.
