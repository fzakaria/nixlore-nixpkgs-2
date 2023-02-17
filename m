From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: fix firefox
Date: Fri, 17 Feb 2023 13:02:35 +0000
Message-ID: <197899.rc1109778310@nixpkgs.nixlore.dev>
In-Reply-To: <197899.patch.7a2a84f74a48@nixpkgs.nixlore.dev>
References: <197899@nixpkgs.nixlore.dev> <197899.patch.7a2a84f74a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197899#discussion_r1109778310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -125,9 +159,29 @@ let
> [...]
>        --set FONTCONFIG_FILE ${fontconfig}
>    '' + lib.optionalString withFirefox ''
> -    FIREFOX_REVISION=$(jq -r '.browsers[] | select(.name == "firefox").revision' $BROWSERS_JSON)
> -    mkdir -p $out/firefox-$FIREFOX_REVISION/firefox
> -    ln -s ${firefox}/bin/firefox $out/firefox-$FIREFOX_REVISION/firefox/firefox
> +    firefoxoutdir=$out/firefox-${browser_revs.firefox}/firefox
> +    mkdir -p $firefoxoutdir
> +    cp -r ${upstream_firefox}/* $firefoxoutdir/

We should think about symlinks or xorg.lndir
