From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pico-sdk: Make full SDK available
Date: Sat, 09 Dec 2023 18:12:42 +0000
Message-ID: <260566.rc1421501289@nixpkgs.nixlore.dev>
In-Reply-To: <260566.patch.1030856f6633@nixpkgs.nixlore.dev>
References: <260566@nixpkgs.nixlore.dev> <260566.patch.1030856f6633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260566#discussion_r1421501289
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pico-sdk/default.nix b/pkgs/development/libraries/pico-sdk/default.nix
> @@ -1,4 +1,5 @@
> -{ lib, stdenv, fetchFromGitHub, cmake }:
> +{ lib, stdenv, fetchFromGitHub, cmake
> +, minimal ? false, }:

Instead of this singular minimal flag, individual feature flags for USB and wireless functionality should probably be provided if possible. Or maybe a way to specify which submodules you want.
