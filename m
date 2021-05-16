From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dduper: init at v0.04
Date: Sun, 16 May 2021 11:43:11 +0000
Message-ID: <123089.rc633081218@nixpkgs.nixlore.dev>
In-Reply-To: <123089.rc633076978@nixpkgs.nixlore.dev>
References: <123089@nixpkgs.nixlore.dev> <123089.rc633076978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123089#discussion_r633081218
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dduper/default.nix b/pkgs/tools/filesystems/dduper/default.nix
> @@ -0,0 +1,51 @@
> +{ lib, stdenv, fetchpatch, fetchFromGitHub, btrfs-progs, python3 }:
> +
> +let
> +  btrfsProgsPatched = btrfs-progs.overrideAttrs (oldAttrs: {
> +    version = "5.9";

oh
I override the version because that's what the patch was made for. Should I use `overrideDerivation`? I hear it's advised against
