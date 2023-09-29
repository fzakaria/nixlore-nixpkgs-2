From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fail when `nixpkgs.config` is set with explicit `pkgs`, remove all `nixpkgs.config` usages in in-tree modules
Date: Fri, 29 Sep 2023 13:43:25 +0000
Message-ID: <257458.rc1341382886@nixpkgs.nixlore.dev>
In-Reply-To: <257458.patch.38461ff27aa4@nixpkgs.nixlore.dev>
References: <257458@nixpkgs.nixlore.dev> <257458.patch.38461ff27aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257458#discussion_r1341382886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mlocate/default.nix b/pkgs/tools/misc/mlocate/default.nix
> @@ -1,8 +1,6 @@
> -{ lib, stdenv, fetchurl, config }:
> +{ lib, stdenv, fetchurl, config, dbfile ? config.locate.dbfile or "/var/cache/locatedb" }:

Tbh I don't know why we have this. Other packages also just hardcode paths.
