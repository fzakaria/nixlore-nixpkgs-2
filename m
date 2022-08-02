From: "bezmuth" <bezmuth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Move most ocamlPackages to cmdLiner_1_1
Date: Tue, 02 Aug 2022 07:17:37 +0000
Message-ID: <184394.rc935198626@nixpkgs.nixlore.dev>
In-Reply-To: <184394.rc934422610@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev> <184394.rc934422610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394#discussion_r935198626
X-GitHub-Login: bezmuth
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

Looks like I made a mistake on the comment, the package hasn't been updated since 2020-07-06.

It might be worth adding an old version of cstruct but that would prevent other packages that rely on newer versions of cstruct from building (if I understand how dune works within nix).
