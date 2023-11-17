From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Fri, 17 Nov 2023 11:18:35 +0000
Message-ID: <186462.rc1397113721@nixpkgs.nixlore.dev>
In-Reply-To: <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1397113721
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-BigFile/default.nix b/pkgs/development/perl-modules/Bio-BigFile/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    sha256 = "277b66ce8acbdd52399e2c5a0cf4e3bd5c74c12b94877cd383d0c4c97740d16d";
> +  };
> +
> +  # Only kent 335 works with Bio-BigFile, see
> +  # - official documentation: https://www.ensembl.org/info/docs/tools/vep/script/vep_download.html#bigfile
> +  # - one of the developer's answer: https://github.com/Ensembl/ensembl-vep/issues/1412
> +  # KENT_SRC is needed for building BioBigfil
> +  KENT_SRC = kent.overrideAttrs (old: rec {

The attribute name `KENT_SRC` is not good in my opinion - `kent'` is more common for this case, the `_SRC` suffix is incorrect - this is not a source derivation.
