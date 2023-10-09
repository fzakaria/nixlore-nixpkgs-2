From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Mon, 09 Oct 2023 19:10:02 +0000
Message-ID: <186462.rc1350711120@nixpkgs.nixlore.dev>
In-Reply-To: <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1350711120
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-BigFile/default.nix b/pkgs/development/perl-modules/Bio-BigFile/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +# This version of bio::DB::bigfile is suited for ENSEMBL VEP
> +# See https://www.ensembl.org/info/docs/tools/vep/script/vep_download.html#bigfile
> +
> +# Only kent 335 works with Bio-BigFile. The kent package on nix must be slightly changed
> +# 1. building utils fails (see patche below)
> +# 2. we need headers (PR submitted for kent package)
> +let
> +  kent335 = kent.overrideAttrs (old: rec {

Is there a link to an upstream issue regarding Bio-BigFile not working with the latest `kent`? If so, put such links in comments.
