From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: split outputs & spring cleaning
Date: Mon, 28 Aug 2023 18:21:41 +0000
Message-ID: <252012.rc1307761050@nixpkgs.nixlore.dev>
In-Reply-To: <252012.patch.e2e33e611c1b@nixpkgs.nixlore.dev>
References: <252012@nixpkgs.nixlore.dev> <252012.patch.e2e33e611c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252012#discussion_r1307761050
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
> @@ -13,7 +13,9 @@ let
>      # so we remove them from binfiles, and add back the ones texlinks purposefully ignore (e.g. mptopdf)
>      removeFormatLinks = lib.mapAttrs (_: attrs:
>        if (attrs ? formats && attrs ? binfiles)
> -      then let formatLinks = lib.catAttrs "name" (lib.filter (f: f.name != f.engine) attrs.formats);
> +      # TLPDB reports erroneously that various metafont binaries like "mf" are format links to engines
> +      # like "mf-nowin"; core-big provides both binaries and links so we simply skip them here
> +      then let formatLinks = lib.catAttrs "name" (lib.filter (f: f.name != f.engine && ! lib.hasSuffix "-nowin" f.engine) attrs.formats);

This was lost in rebase, apparently, but it's rather important!
