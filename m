From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Fri, 08 Jan 2021 15:01:53 +0000
Message-ID: <105877.rc553994386@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc553443150@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc553443150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r553994386
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -5,57 +5,76 @@
> [...]
> +  versionAtLeast = v: (version == "dev") || (stdenv.lib.versionAtLeast coq-version v);
> +  ideFlags = optionalString (buildIde && !versionAtLeast "8.10")
>      "-lablgtkdir ${ocamlPackages.lablgtk}/lib/ocaml/*/site-lib/lablgtk2 -coqide opt";
>    csdpPatch = if csdp != null then ''
>      substituteInPlace plugins/micromega/sos.ml --replace "; csdp" "; ${csdp}/bin/csdp"
>      substituteInPlace plugins/micromega/coq_micromega.ml --replace "System.is_in_system_path \"csdp\"" "true"
>    '' else "";
> +  ocamlPackages = if isNull (args.ocamlPackages or null) then args.ocamlPackages else

There are two reasons combined that made me duplicate this predicate that would not possibly make me duplicate any other. 1. it's a scoped argument, which is passed implicitly by callPackage, so I cannot prevent it from being always set whereas I wanted it to be optional. 2. it's the only argument that is both a derivation and needs to change depending on the Coq version.

I don't see how this is yet another overriding mechanism, I'm merly reusing `.override` provided by `callPackage`.

Do you see another solution that would make it possible to have the following two derivation build correctly:
- `coq.override {version = "8.10"};`
- `coq.override {version = "d370a9d1328a4e1cdb9d02ee032f605a9d94ec7a"; customOcamlPackages = ocaml-ng.ocamlPackages_4_09;}`;

Now I tried those two commands, I realize that the second one does not work anymore since I started using `fetchzip` everywhere. See my next comment.
