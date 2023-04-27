From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: unpack and expose useful tlpkg/ content; run postaction scripts
Date: Thu, 27 Apr 2023 11:34:46 +0000
Message-ID: <227803.rc1179019729@nixpkgs.nixlore.dev>
In-Reply-To: <227803.rc1178530176@nixpkgs.nixlore.dev>
References: <227803@nixpkgs.nixlore.dev> <227803.rc1178530176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227803#discussion_r1179019729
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

Now `fmtutil` is wrapped properly and should work in all cases (unless you export a `TEXMFCNF` that points at an incompatible install, but would break a native TeX Live too).
