From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ounit2: 2.2.6 -> 2.2.7
Date: Fri, 12 May 2023 14:08:04 +0000
Message-ID: <222524.rc1192428526@nixpkgs.nixlore.dev>
In-Reply-To: <222524.patch.dc6df9b73dd6@nixpkgs.nixlore.dev>
References: <222524@nixpkgs.nixlore.dev> <222524.patch.dc6df9b73dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222524#discussion_r1192428526
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ounit2/default.nix b/pkgs/development/ocaml-modules/ounit2/default.nix
> @@ -4,11 +4,13 @@ buildDunePackage (rec {
>    minimalOCamlVersion = "4.04";
>  
>    pname = "ounit2";
> -  version = "2.2.6";
> +  version = "2.2.7";
> +
> +  duneVersion = if lib.versionAtLeast ocaml.version "4.08" then "3" else "1";

Why this change? It currently works fine with dune 3 for all versions of OCaml.
