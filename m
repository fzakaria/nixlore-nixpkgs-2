From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: unpack and expose useful tlpkg/ content; run postaction scripts
Date: Mon, 24 Apr 2023 12:12:01 +0000
Message-ID: <227803.rc1175195330@nixpkgs.nixlore.dev>
In-Reply-To: <227803.rc1174680539@nixpkgs.nixlore.dev>
References: <227803@nixpkgs.nixlore.dev> <227803.rc1174680539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227803#discussion_r1175195330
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

Oh, so I only did the trivial 1% here, which is generating the config file. Weird that `xetex.pl` (the postaction) uses `kpsewhich -var-value=FONTCONFIG_PATH`, which returns a folder in `TEXMFSYSVAR`, but then `xetex` does not use it. I guess I'll put the TODO back, with more details.

If only those freedesktop variables supported `:` in the same way kpathsea understands it, i.e. if we could specify `FONTCONFIG_PATH=texmf-var/fonts/conf:` where the `:` means system defaults. But it's not how it works as far as I understand.
