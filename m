From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_4_12: use ppxlib 0.22.0
Date: Thu, 18 Mar 2021 13:54:15 +0000
Message-ID: <116730.rc596890489@nixpkgs.nixlore.dev>
In-Reply-To: <116730.rc596730170@nixpkgs.nixlore.dev>
References: <116730@nixpkgs.nixlore.dev> <116730.rc596730170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116730#discussion_r596890489
X-GitHub-Login: sternenseemann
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

What's the reasoning for this? I tried to be conservative and only wanted to add the update when absolutely necessary (4.12) since when I last tried to update ppxlib to > 0.15.0 it broke a lot of stuff. Has the situation changed?
