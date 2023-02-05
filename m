From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rWrapper and rstudioWrapper: adding .site files
Date: Sun, 05 Feb 2023 03:34:30 +0000
Message-ID: <209833.rc1096617440@nixpkgs.nixlore.dev>
In-Reply-To: <209833.rc1095178598@nixpkgs.nixlore.dev>
References: <209833@nixpkgs.nixlore.dev> <209833.rc1095178598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209833#discussion_r1096617440
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-rstudio.nix b/pkgs/development/r-modules/wrapper-rstudio.nix
> @@ -38,6 +59,9 @@ runCommand (rstudio.name + "-wrapper")
>        echo -n $R_LIBS_SITE | sed -e 's/:/", "/g' >> $out/$fixLibsR
>        echo -n "\"))" >> $out/$fixLibsR
>        echo >> $out/$fixLibsR
> +      makeWrapper "${R}/bin/R" "$out/bin/R" \

I gave this a try in ae07707cbac48481557b8f9f2b20625d9655581c, but there are two issues:

1. RStudio overrides Renviron similarly to what it does with R_LIBS_SITE
2. Even if it worked, any change to rWrapper would then trigger an RStudio rebuild, which is wasteful

Is there another way to avoid the duplication, and keep the wrapper level insertion for RStudio? The rWrapper is most important because the professional RStudio product supports multiple versions of R, calling each directly and without overriding the files.
