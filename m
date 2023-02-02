From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rWrapper and rstudioWrapper: adding .site files
Date: Thu, 02 Feb 2023 22:55:19 +0000
Message-ID: <209833.rc1095178598@nixpkgs.nixlore.dev>
In-Reply-To: <209833.patch.ae07707cbac4@nixpkgs.nixlore.dev>
References: <209833@nixpkgs.nixlore.dev> <209833.patch.ae07707cbac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209833#discussion_r1095178598
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-rstudio.nix b/pkgs/development/r-modules/wrapper-rstudio.nix
> @@ -38,6 +59,9 @@ runCommand (rstudio.name + "-wrapper")
>        echo -n $R_LIBS_SITE | sed -e 's/:/", "/g' >> $out/$fixLibsR
>        echo -n "\"))" >> $out/$fixLibsR
>        echo >> $out/$fixLibsR
> +      makeWrapper "${R}/bin/R" "$out/bin/R" \

Shouldn't these be set below for the rstudio/rsession/rserver wrappers?
