From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.caqti: init at 1.3.0
Date: Sun, 24 Jan 2021 13:30:13 +0000
Message-ID: <110657.rc563293107@nixpkgs.nixlore.dev>
In-Reply-To: <110657.patch.d807e0973441@nixpkgs.nixlore.dev>
References: <110657@nixpkgs.nixlore.dev> <110657.patch.d807e0973441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110657#discussion_r563293107
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -751,6 +751,8 @@ let
>  
>      pgocaml_ppx = callPackage ../development/ocaml-modules/pgocaml/ppx.nix {};
>  
> +    ocaml_postgresql = callPackage ../development/ocaml-modules/postgresql {};

Please use `postgresql` as attribute name (i.e., the same as the name of the directory and the same as the name used by `dune` and `ocamlfind`). There are other ways to avoid infinite recursion than using a surprising name; see `gnuplot` for instance.
