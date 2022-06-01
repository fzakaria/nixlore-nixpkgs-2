From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlformat: 0.21.0 -> 0.22.4
Date: Wed, 01 Jun 2022 11:07:31 +0000
Message-ID: <175670.rc886677854@nixpkgs.nixlore.dev>
In-Reply-To: <175670.rc886420217@nixpkgs.nixlore.dev>
References: <175670@nixpkgs.nixlore.dev> <175670.rc886420217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175670#discussion_r886677854
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlformat/generic.nix b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
> @@ -62,6 +63,7 @@ buildDunePackage {
>      then [
>        base
>        (if lib.versionAtLeast version "0.21.0" then cmdliner_1_1 else cmdliner_1_0)
> +      csexp # lib.versionAtLeast version "0.22.4"

This is only needed for the `0.22.4` version and we couldn't find a way of adding it only at this specific version without copying and pasting the whole dependency list.

What do you think?
