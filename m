From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_deriving: 4.5 -> 5.1 and related changes
Date: Sat, 09 Jan 2021 10:06:50 +0000
Message-ID: <108137.rc554345120@nixpkgs.nixlore.dev>
In-Reply-To: <108137.rc554340054@nixpkgs.nixlore.dev>
References: <108137@nixpkgs.nixlore.dev> <108137.rc554340054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108137#discussion_r554345120
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -929,12 +929,13 @@ let
> [...]
> +    ppx_deriving = callPackage ../development/ocaml-modules/ppx_deriving { };
>  
> -    ppx_deriving_protobuf = callPackage ../development/ocaml-modules/ppx_deriving_protobuf {};
> +    ppx_deriving-4-5 = callPackage ../development/ocaml-modules/ppx_deriving/4.5.nix { };
> +
> +    ppx_deriving_protobuf = callPackage ../development/ocaml-modules/ppx_deriving_protobuf {
> +      ppx_deriving = ppx_deriving-4-5;
> +    };

Yeah, we can do that if it is okay with you, I have no special interest in keeping it.
