From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.re: 1.9.0 -> 1.10.4
Date: Fri, 14 Oct 2022 09:35:43 +0000
Message-ID: <195928.rc995559473@nixpkgs.nixlore.dev>
In-Reply-To: <195928.rc995456632@nixpkgs.nixlore.dev>
References: <195928@nixpkgs.nixlore.dev> <195928.rc995456632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195928#discussion_r995559473
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/re/default.nix b/pkgs/development/ocaml-modules/re/default.nix
> @@ -2,15 +2,13 @@
> [...]
>  buildDunePackage rec {
>    pname = "re";
> -  version = "1.9.0";
> +  version = "1.10.4";
>  
> -  minimumOCamlVersion = "4.02";
> -
> -  useDune2 = lib.versionAtLeast ocaml.version "4.08";

Both attributes work together: if you want to use dune 2 for all versions, then raise `minimalOCamlVersion` to 4.08 at least. Otherwise, continue using dune 1 for OCaml < 4.08 as is currently the case.
