From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: Upgrade ocamlformat and ppxlib
Date: Sat, 16 Jan 2021 16:24:50 +0000
Message-ID: <109288.rc558950118@nixpkgs.nixlore.dev>
In-Reply-To: <109288.rc558909319@nixpkgs.nixlore.dev>
References: <109288@nixpkgs.nixlore.dev> <109288.rc558909319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109288#discussion_r558950118
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlformat/generic.nix b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
> @@ -39,7 +41,23 @@ buildDunePackage rec {
>    useDune2 = true;
>  
>    buildInputs =
> -    if lib.versionAtLeast version "0.14"
> +    if lib.versionAtLeast version "0.15.1"

The only difference between 0.15.0 and 0.15.1 is the change in dependency (ocaml-migrate-parsetree vs ppxlib) but the exact version should be specified and checked into projects that use this tool. This means that every versions of OCamlformat are required.
