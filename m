From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Move most ocamlPackages to cmdLiner_1_1
Date: Mon, 01 Aug 2022 11:26:33 +0000
Message-ID: <184394.rc934422610@nixpkgs.nixlore.dev>
In-Reply-To: <184394.patch.31a7fd7d81e4@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev> <184394.patch.31a7fd7d81e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394#discussion_r934422610
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix b/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
> @@ -21,5 +21,9 @@ buildDunePackage rec {
>      homepage = "https://github.com/mirage/mirage-block-ramdisk";
>      license = licenses.isc;
>      maintainers = with maintainers; [ ehmry ];
> +    # mirage-block-ramdisk uses an incompatable version of cstruct (<6.1.0) and
> +    # is only dependen on by other broken packages. No update has been pushed
> +    # since 2022-07-06, so might be abandoned?
> +    broken = true;

Maybe we could create an issue on their repo to fix up cstruct compatibility or package an older version into nixpkgs?
