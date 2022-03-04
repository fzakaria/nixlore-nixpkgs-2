From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Fri, 04 Mar 2022 11:01:12 +0000
Message-ID: <162745.rc819474042@nixpkgs.nixlore.dev>
In-Reply-To: <162745.patch.6d2c62dd95cf@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev> <162745.patch.6d2c62dd95cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r819474042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/facile/default.nix b/pkgs/development/ocaml-modules/facile/default.nix
> @@ -11,6 +11,8 @@ buildDunePackage rec {
>  
>    doCheck = true;
>  
> +  postPatch = if lib.versionAtLeast ocaml.version "4.12" then "dune upgrade" else "";

```suggestion
  postPatch = lib.optionalString (lib.versionAtLeast ocaml.version "4.12") "dune upgrade";
```
