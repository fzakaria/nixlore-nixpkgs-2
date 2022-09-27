From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Tue, 27 Sep 2022 12:23:35 +0000
Message-ID: <188389.rc981170372@nixpkgs.nixlore.dev>
In-Reply-To: <188389.rc980392506@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev> <188389.rc980392506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#discussion_r981170372
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cstruct/lwt.nix b/pkgs/development/ocaml-modules/cstruct/lwt.nix
> @@ -4,11 +4,11 @@ if lib.versionOlder (cstruct.version or "1") "3"
> [...]
>  else
>  
> -buildDunePackage {
> -  pname = "cstruct-lwt";
> -  inherit (cstruct) version src useDune2 meta;
> +  buildDunePackage {
> +    pname = "cstruct-lwt";
> +    inherit (cstruct) version src meta;

`minimalOCamlVersion` is consumed by `buildDunePackage` and is not an attribute to the resulting derivation.

So you cannot write `inherit (cstruct) minimalOCamlVersion` (well, this can be written but won’t evaluate).

Moreover, by design, this information is implicitly inherited. It’s not needed to repeat the information that’s already there.
