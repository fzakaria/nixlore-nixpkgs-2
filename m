From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ounit2: 2.2.6 -> 2.2.7
Date: Wed, 22 Mar 2023 12:01:26 +0000
Message-ID: <222524.rc1144686385@nixpkgs.nixlore.dev>
In-Reply-To: <222524@nixpkgs.nixlore.dev>
References: <222524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222524#discussion_r1144686385
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/qcheck/ounit.nix b/pkgs/development/ocaml-modules/qcheck/ounit.nix
> @@ -1,10 +1,17 @@
> [...]
> +{ lib, buildDunePackage, ocaml, qcheck-core, ounit }:
>  
>  buildDunePackage {
>    pname = "qcheck-ounit";
>  
>    inherit (qcheck-core) version src;
>  
> +  duneVersion = "3";

```suggestion
  duneVersion = "3";
```
IMO, `duneVersion` is configurePhase. I'd expect it after patchPhase before buildPhase.
