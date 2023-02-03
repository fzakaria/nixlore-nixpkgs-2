From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rWrapper and rstudioWrapper: adding .site files
Date: Fri, 03 Feb 2023 01:35:43 +0000
Message-ID: <209833.rc1095259331@nixpkgs.nixlore.dev>
In-Reply-To: <209833.rc1095178598@nixpkgs.nixlore.dev>
References: <209833@nixpkgs.nixlore.dev> <209833.rc1095178598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209833#discussion_r1095259331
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

Just to check my understanding, are you suggesting that we just have the rstudio wrapper call the rWrapper? I'd also like to get rid of the duplication and force consistency between the IDE and CLI Rs, since the former often calls the latter in HPC applications.
