From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] crawl: 0.29 -> 0.30.1
Date: Fri, 04 Aug 2023 21:46:50 +0000
Message-ID: <245227.rc1284869437@nixpkgs.nixlore.dev>
In-Reply-To: <245227.patch.bd64e7a6e277@nixpkgs.nixlore.dev>
References: <245227@nixpkgs.nixlore.dev> <245227.patch.bd64e7a6e277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245227#discussion_r1284869437
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
> @@ -1,77 +1,117 @@
> [...]
>    postInstall = ''
> -    ${lib.optionalString tileMode "mv $out/bin/crawl $out/bin/crawl-tiles"}
> -    sed -i 's#/usr/games/##' debian/crawl${lib.optionalString tileMode "-tiles"}.desktop
> -    install -m 444 -D debian/crawl${lib.optionalString tileMode "-tiles"}.desktop \
> -      $out/share/applications/crawl${lib.optionalString tileMode "-tiles"}.desktop
> -    install -m 444 -D dat/tiles/stone_soup_icon-512x512.png $out/share/icons/hicolor/512x512/apps/crawl.png
> +    make install-xdg-data ${builtins.concatStringsSep " " finalAttrs.makeFlags}
> +    ${lib.optionalString tileMode ''

Use `+` instead of interpolation.
