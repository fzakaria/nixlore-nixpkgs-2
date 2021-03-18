From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_4_12: use ppxlib 0.22.0
Date: Thu, 18 Mar 2021 10:29:27 +0000
Message-ID: <116730.rc596730170@nixpkgs.nixlore.dev>
In-Reply-To: <116730.patch.6719514533b7@nixpkgs.nixlore.dev>
References: <116730@nixpkgs.nixlore.dev> <116730.patch.6719514533b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116730#discussion_r596730170
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -929,7 +929,14 @@ let
>  
>      ppxfind = callPackage ../development/ocaml-modules/ppxfind { };
>  
> -    ppxlib = callPackage ../development/ocaml-modules/ppxlib { };
> +    ppxlib = callPackage ../development/ocaml-modules/ppxlib {
> +      version =
> +        if lib.versionAtLeast ocaml.version "4.12"

```suggestion
        if lib.versionAtLeast ocaml.version "4.08"
```
