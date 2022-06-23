From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkblayout-state: drop unneeded qt4 dep
Date: Thu, 23 Jun 2022 17:54:12 +0000
Message-ID: <178743.rc905310622@nixpkgs.nixlore.dev>
In-Reply-To: <178743.patch.6db6fe4d1c14@nixpkgs.nixlore.dev>
References: <178743@nixpkgs.nixlore.dev> <178743.patch.6db6fe4d1c14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178743#discussion_r905310622
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xkblayout-state/default.nix b/pkgs/applications/misc/xkblayout-state/default.nix
> @@ -1,17 +1,17 @@
> -{ lib, stdenv, fetchFromGitHub, qt4 }:
> +{ lib, stdenv, fetchFromGitHub, libX11 }:
>  
>  stdenv.mkDerivation rec {
>    pname = "xkblayout-state";
> -  version = "1b";
> +  version = "unstable-2021-11-06";

Your commit message and PR title say "drop unneeded qt4 dep" but here you update the package.

Updates ought to always be run-tested by reviewers, imho.

Merely removing a declared dependency that has never been used, however, is much simpler to reason about and review without tests.

So please amend your commit/PR or split out the update bits.
