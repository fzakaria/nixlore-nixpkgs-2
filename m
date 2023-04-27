From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: unpack and expose useful tlpkg/ content; run postaction scripts
Date: Thu, 27 Apr 2023 10:50:35 +0000
Message-ID: <227803.rc1178977115@nixpkgs.nixlore.dev>
In-Reply-To: <227803.rc1178530176@nixpkgs.nixlore.dev>
References: <227803@nixpkgs.nixlore.dev> <227803.rc1178530176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227803#discussion_r1178977115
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

Oof, that's because `fmtutil` is not wrapped, because it was patched manually. But we don't need to patch it manually anymore, so this is easy to fix.
