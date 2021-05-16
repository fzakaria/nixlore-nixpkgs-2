From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dduper: init at v0.04
Date: Sun, 16 May 2021 16:04:23 +0000
Message-ID: <123089.rc633107638@nixpkgs.nixlore.dev>
In-Reply-To: <123089.rc633076978@nixpkgs.nixlore.dev>
References: <123089@nixpkgs.nixlore.dev> <123089.rc633076978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123089#discussion_r633107638
X-GitHub-Login: symphorien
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

you are currently patching the nixpkgs version of btrfs-progs, and the patch applies, so all good. It's probably better to keep the newer version of nixpkgs anyway. Overriding version with overrideDerivation or overrideAttrs only changes the name of the derivation, not it's src attribute.
