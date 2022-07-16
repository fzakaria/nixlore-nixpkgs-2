From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam2json: init at v0.2
Date: Sat, 16 Jul 2022 20:42:21 +0000
Message-ID: <181758.rc922719492@nixpkgs.nixlore.dev>
In-Reply-To: <181758.patch.fcd75613ea1f@nixpkgs.nixlore.dev>
References: <181758@nixpkgs.nixlore.dev> <181758.patch.fcd75613ea1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181758#discussion_r922719492
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13938,6 +13938,8 @@ with pkgs;
>  
>    opam-installer = callPackage ../development/tools/ocaml/opam/installer.nix { };
>  
> +  inherit (ocamlPackages) opam2json;

Why is this is `ocamlPackages`? Does the behavior of the `opam2json` binary depend on the version of the OCaml compiler used to build it? If not, please let it out of `ocamlPackages`.
