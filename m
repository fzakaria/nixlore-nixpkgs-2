From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flann: refactor
Date: Thu, 08 Jul 2021 09:10:26 +0000
Message-ID: <129491.rc666013637@nixpkgs.nixlore.dev>
In-Reply-To: <129491.rc665789393@nixpkgs.nixlore.dev>
References: <129491@nixpkgs.nixlore.dev> <129491.rc665789393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129491#discussion_r666013637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flann/default.nix b/pkgs/development/libraries/flann/default.nix
> @@ -1,24 +1,58 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, unzip, cmake, python }:
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, fetchpatch
> +, unzip
> +, cmake
> +, python ? null

Boost is not a good example here because the python there gets most of the time overwritten with something else. Outside of pytonPackages python3 should always be used.
