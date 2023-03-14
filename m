From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Tue, 14 Mar 2023 15:16:55 +0000
Message-ID: <220894.rc1135721419@nixpkgs.nixlore.dev>
In-Reply-To: <220894.patch.4ce92795035c@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev> <220894.patch.4ce92795035c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#discussion_r1135721419
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15577,10 +15577,16 @@ with pkgs;
>    };
>  
>    ocaml-ng = callPackage ./ocaml-packages.nix { };
> -  ocaml = ocamlPackages.ocaml;
>  
> +  # Ocaml package sets
> +  ocamlPackages_4_13 = recurseIntoAttrs ocaml-ng.ocamlPackages_4_13;

I don't think we need to add 4.13 to top-level: `ocamlPackages` is already at 4.14.

```suggestion
```
