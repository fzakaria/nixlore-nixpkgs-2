From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: unpack and expose useful tlpkg/ content; run postaction scripts
Date: Sat, 13 May 2023 22:32:37 +0000
Message-ID: <227803.rc1193047340@nixpkgs.nixlore.dev>
In-Reply-To: <227803.rc1178530176@nixpkgs.nixlore.dev>
References: <227803@nixpkgs.nixlore.dev> <227803.rc1178530176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227803#discussion_r1193047340
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -195,7 +209,6 @@ in (buildEnv {
>        rm "$link"
>        makeWrapper "$target" "$link" \
>          --prefix PATH : "${gnused}/bin:${gnugrep}/bin:${coreutils}/bin:$out/bin:${perl}/bin" \
> -        --prefix PERL5LIB : "$PERL5LIB" \

Oh, I didn't see `tlmgr` coming. I was grepping through the old scripts folder of scheme-full and didn't realise I was pulling new scripts in. The other perl scripts do now show weird `@INC` shenanigans, or at least not `TEXMFROOT` related (I don't remember at this point), rather they need the `buildPerlPackage` treatment. Presumably to become part or build on top of #225503. Thanks for checking carefully!

Since we already ship non-working scripts, I agree we can wait to fix `tlmgr` later.
