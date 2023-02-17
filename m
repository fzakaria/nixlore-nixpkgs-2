From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: fix firefox
Date: Fri, 17 Feb 2023 13:04:25 +0000
Message-ID: <197899.rc1109780556@nixpkgs.nixlore.dev>
In-Reply-To: <197899.patch.7a2a84f74a48@nixpkgs.nixlore.dev>
References: <197899@nixpkgs.nixlore.dev> <197899.patch.7a2a84f74a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197899#discussion_r1109780556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -125,9 +159,29 @@ let
> [...]
> +      chmod u-w "$i"
> +    done
> +
> +    # create the wrapper script
> +    rm $firefoxoutdir/firefox
> +    <"$wrapper" grep -vE '^exec ' > $firefoxoutdir/firefox
> +    echo "exec \"$firefoxoutdir/firefox-bin\" \"\$@\"" >> $firefoxoutdir/firefox
> +    chmod a+x $firefoxoutdir/firefox

We can't use wrapProgram?
