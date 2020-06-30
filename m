From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.irmin*:_2.1.0_=E2=86=92_2.2.0?=
Date: Tue, 30 Jun 2020 07:04:21 +0000
Message-ID: <91788.rc447455968@nixpkgs.nixlore.dev>
In-Reply-To: <91788.patch.fe42ad236245@nixpkgs.nixlore.dev>
References: <91788@nixpkgs.nixlore.dev> <91788.patch.fe42ad236245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91788#discussion_r447455968
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/irmin/default.nix b/pkgs/development/ocaml-modules/irmin/default.nix
> @@ -27,5 +22,4 @@ buildDunePackage rec {
>      license = lib.licenses.isc;
>      maintainers = [ lib.maintainers.vbgl ];
>    };
> -
> -}
> +} // (import ./src.nix { inherit fetchurl; }))

Why don’t you inherit the `src` and `version` attributes from `ppx_irmin`? I find this clearer but maybe it is just a matter of taste.
