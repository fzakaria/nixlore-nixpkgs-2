From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.rrd: init at 2.0.3
Date: Mon, 25 Sep 2023 11:33:42 +0000
Message-ID: <257246.rc1335759490@nixpkgs.nixlore.dev>
In-Reply-To: <257246.patch.cce9a4811748@nixpkgs.nixlore.dev>
References: <257246@nixpkgs.nixlore.dev> <257246.patch.cce9a4811748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257246#discussion_r1335759490
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/rrd/default.nix b/pkgs/development/php-packages/rrd/default.nix
> @@ -0,0 +1,17 @@
> +{ buildPecl, lib, pkg-config, rrdtool }:
> +
> +buildPecl {
> +  pname = "rrd";
> +
> +  version = "2.0.3";
> +  sha256 = "sha256-pCFh5YzcioU7cs/ymJidy96CsPdkVt1ZzgKFTJK3MPc=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
