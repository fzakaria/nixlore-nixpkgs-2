From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] stdenv: add pure Linux stdenv support for powerpc64le and sparc64
Date: Mon, 15 Nov 2021 10:44:59 +0000
Message-ID: <141448.rc749203242@nixpkgs.nixlore.dev>
In-Reply-To: <141448.patch.1e4c597518c6@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev> <141448.patch.1e4c597518c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448#discussion_r749203242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/scratch/default.nix b/pkgs/stdenv/linux/scratch/default.nix
> @@ -0,0 +1,9 @@
> +# Usage: nix-build ./default.nix --argstr to powerpc64le-linux -A dist
> +{ from ? builtins.currentSystem, to, nixpkgs ? import ../../../.. }:

That could break with flakes because currentSystem is not defined there.
