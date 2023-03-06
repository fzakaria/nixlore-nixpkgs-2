From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] leo2, statverif: add darwin support
Date: Mon, 06 Mar 2023 17:25:39 +0000
Message-ID: <219836.rc1126792499@nixpkgs.nixlore.dev>
In-Reply-To: <219836.rc1126771101@nixpkgs.nixlore.dev>
References: <219836@nixpkgs.nixlore.dev> <219836.rc1126771101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219836#discussion_r1126792499
X-GitHub-Login: Atemu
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

I think I'd prefer that. Also with that explanation you just wrote as a comment to explain its existence and need.

Perhaps ocaml 4.05 should probably be aliased to `ocamlPackages_4_14_unsafe_string` on aarch64-darwin.
