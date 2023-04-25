From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: unpack and expose useful tlpkg/ content; run postaction scripts
Date: Tue, 25 Apr 2023 13:20:11 +0000
Message-ID: <227803.rc1176509359@nixpkgs.nixlore.dev>
In-Reply-To: <227803.rc1174680539@nixpkgs.nixlore.dev>
References: <227803@nixpkgs.nixlore.dev> <227803.rc1174680539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227803#discussion_r1176509359
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -311,5 +336,3 @@ in (buildEnv {
>    ''
>    ;
>  }).overrideAttrs (_: { allowSubstitutes = true; })
> -# TODO: make TeX fonts visible by fontconfig: it should be enough to install an appropriate file
> -#       similarly, deal with xe(la)tex font visibility?

The TODO is back, just further up next to the postactions. There is a new comment based on details found in `texmf.cnf`: allegedly, the new `fonts.conf` is read by MkIV (but not by xetex, by design).

A solution to the xetex problem is probably to attach a `fonts` attribute to the output of `texlive.combine` (sort of a split output) which symlinks the font folder, for inclusion in the `fonts.fonts` option. I don't use NixOS so I won't attempt a PR, I wouldn't be able to test it.
