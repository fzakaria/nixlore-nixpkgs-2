From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flann: refactor
Date: Thu, 08 Jul 2021 01:57:27 +0000
Message-ID: <129491.rc665815721@nixpkgs.nixlore.dev>
In-Reply-To: <129491.rc665789393@nixpkgs.nixlore.dev>
References: <129491@nixpkgs.nixlore.dev> <129491.rc665789393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129491#discussion_r665815721
X-GitHub-Login: mikepurvis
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

Yeah, I think that'll work fine. I wasn't sure what the policy on using `python3` explicitly— a lot of packages seem to just use `python`, eg:

https://github.com/NixOS/nixpkgs/blob/nixos-21.05/pkgs/development/libraries/boost/generic.nix#L1
