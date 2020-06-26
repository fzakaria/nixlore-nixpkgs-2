From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkFont derivation for unified font packaging
Date: Fri, 26 Jun 2020 06:49:16 +0000
Message-ID: <91518.rc445999119@nixpkgs.nixlore.dev>
In-Reply-To: <91518.rc445881178@nixpkgs.nixlore.dev>
References: <91518@nixpkgs.nixlore.dev> <91518.rc445881178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91518#discussion_r445999119
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkfont.nix b/pkgs/build-support/mkfont.nix
> @@ -0,0 +1,60 @@
> [...]
> +    find -type f,l
> +
> +    find -iname '*.ttc' -print0 | xargs -0 -r install -v -m644 --target $out/share/fonts/truetype/ -D
> +    find -iname '*.ttf' -print0 | xargs -0 -r install -v -m644 --target $out/share/fonts/truetype/ -D
> +    find -iname '*.otf' -print0 | xargs -0 -r install -v -m644 --target $out/share/fonts/opentype/ -D
> +    find -iname '*.bdf' -print0 | xargs -0 -r install -v -m644 --target $out/share/fonts/misc/ -D
> +    find -iname '*.otb' -print0 | xargs -0 -r install -v -m644 --target $out/share/fonts/misc/ -D
> +    find -iname '*.psf' -print0 | xargs -0 -r install -v -m644 --target $out/share/consolefonts/ -D

You mean to have a function `installFont "*.ttc" $out/share/fonts/truetype` instead of the lines here in the end? Or just one overall?

I left things simple and in one place to keep everything as approachable as possible, at least for development and an initial round of feedback. We can definitely extract some stuff, but we should also keep in mind that more magic also means less self-documenting.
