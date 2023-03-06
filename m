From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] leo2, statverif: add darwin support
Date: Mon, 06 Mar 2023 17:19:25 +0000
Message-ID: <219836.rc1126785451@nixpkgs.nixlore.dev>
In-Reply-To: <219836.rc1126771101@nixpkgs.nixlore.dev>
References: <219836@nixpkgs.nixlore.dev> <219836.rc1126771101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219836#discussion_r1126785451
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37162,8 +37162,11 @@ with pkgs;
> [...]
>  
> -  leo2 = callPackage ../applications/science/logic/leo2
> -    { inherit (ocaml-ng.ocamlPackages_4_05) ocaml camlp4; };
> +  leo2 = callPackage ../applications/science/logic/leo2 {
> +    ocamlPackages = ocaml-ng.mkOcamlPackages (ocaml-ng.ocamlPackages_4_14.ocaml.override {
> +      unsafeStringSupport = true;
> +    });
> +  };

The reason some packages remain on the obsolete OCaml 4.05 is that this is the last version allowing strings to be mutable. Enabling `unsafeStringSupport` often allows them to bump directly to the last versions in the 4 series, which support aarch64-darwin.

If this is too complex for all-packages, maybe it's time to introduce `ocamlPackages_4_14_unsafe_string`, as [what was done on OPAM](https://ocaml.org/p/ocaml-variants/4.11.2%2Bdefault-unsafe-string)?
