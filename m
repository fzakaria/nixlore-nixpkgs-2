From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datefudge: work correctly even if GNU date is not in PATH
Date: Sun, 20 Dec 2020 16:03:38 +0000
Message-ID: <94045.rc546395833@nixpkgs.nixlore.dev>
In-Reply-To: <94045.patch.1f0378fee718@nixpkgs.nixlore.dev>
References: <94045@nixpkgs.nixlore.dev> <94045.patch.1f0378fee718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94045#discussion_r546395833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/datefudge/default.nix b/pkgs/tools/system/datefudge/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchgit, fetchpatch }:
> +{ stdenv, lib, fetchgit, fetchpatch, makeWrapper, coreutils ? null }:

I would prefer if we just always pass in coreutils if this is possible. It would make this file less complex and coreutils is likely already downloaded anyway.
