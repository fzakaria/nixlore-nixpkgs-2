From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Sun, 12 Dec 2021 03:33:59 +0000
Message-ID: <95831.rc767218345@nixpkgs.nixlore.dev>
In-Reply-To: <95831.patch.fd51177e5c91@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.patch.fd51177e5c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r767218345
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-rstudio.nix b/pkgs/development/r-modules/wrapper-rstudio.nix
> @@ -22,14 +29,27 @@ runCommand (rstudio.name + "-wrapper") {
> [...]
> +      echo -n $R_LIBS_SITE | sed -e 's/:/", "/g' >> $out/$fixLibsR
> +      echo -n "\"))" >> $out/$fixLibsR
> +      echo >> $out/$fixLibsR
> +    '' +
> +    (if
> +      rstudio.server then ''
> +      makeWrapper ${rstudio}/bin/rsession $out/bin/rsession \
> +        --set R_PROFILE_USER $out/$fixLibsR --set FONTCONFIG_FILE ${fontconfig.out}/etc/fonts/fonts.conf

I think I added this fix for some fonts that didn't display correctly, not for this PR but it might be worth checking if this would be useful the desktop version
