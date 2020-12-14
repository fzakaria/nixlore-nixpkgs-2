From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Mon, 14 Dec 2020 16:55:30 +0000
Message-ID: <105877.rc542543509@nixpkgs.nixlore.dev>
In-Reply-To: <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r542543509
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/interval/default.nix b/pkgs/development/coq-modules/interval/default.nix
> @@ -1,46 +1,23 @@
> [...]
> -    inherit (param) sha256;
> -  };
> +{ stdenv, lib, mkCoqDerivation, which, coq, coquelicot, flocq, mathcomp
> +, bignums ? null, version ? null }:
> +
> +with lib; mkCoqDerivation {
> +  pname = "interval";
> +  domain = "gforge.inria.fr";

Now available at https://gitlab.inria.fr/coqinterval/interval
