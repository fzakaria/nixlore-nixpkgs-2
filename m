From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_deriving: 4.5 -> 5.1 and related changes
Date: Sat, 09 Jan 2021 10:01:15 +0000
Message-ID: <108137.rc554341535@nixpkgs.nixlore.dev>
In-Reply-To: <108137.patch.0fcbd37ab120@nixpkgs.nixlore.dev>
References: <108137@nixpkgs.nixlore.dev> <108137.patch.0fcbd37ab120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108137#discussion_r554341535
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving/default.nix b/pkgs/development/ocaml-modules/ppx_deriving/default.nix
> @@ -1,20 +1,26 @@
> [...]
>  buildDunePackage rec {
>    pname = "ppx_deriving";
> -  version = "4.5";
> +  version = "5.1";
> +
> +  useDune2 = true;
> +
> +  minimumOCamlVersion = "4.05";

This restriction actually removes quite a few packages from nixpkgs. Is it a big deal? Adding also version 5.0 for OCaml ≤ 4.04 might not be too much of a burden.
