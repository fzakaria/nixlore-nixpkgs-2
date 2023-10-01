From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fail when `nixpkgs.config` is set with explicit `pkgs`, remove all `nixpkgs.config` usages in in-tree modules
Date: Sun, 01 Oct 2023 15:45:31 +0000
Message-ID: <257458.rc1342153176@nixpkgs.nixlore.dev>
In-Reply-To: <257458.rc1341382886@nixpkgs.nixlore.dev>
References: <257458@nixpkgs.nixlore.dev> <257458.rc1341382886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257458#discussion_r1342153176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mlocate/default.nix b/pkgs/tools/misc/mlocate/default.nix
> @@ -1,8 +1,6 @@
> -{ lib, stdenv, fetchurl, config }:
> +{ lib, stdenv, fetchurl, config, dbfile ? config.locate.dbfile or "/var/cache/locatedb" }:

I think this can be accomplished with symlinks which removes some not really required complexity.
