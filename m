From: "cirkku" <cirkku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] colloid: init at 2022-05-15
Date: Mon, 28 Aug 2023 11:12:29 +0000
Message-ID: <173069.rc1307289858@nixpkgs.nixlore.dev>
In-Reply-To: <173069.rc1306909921@nixpkgs.nixlore.dev>
References: <173069@nixpkgs.nixlore.dev> <173069.rc1306909921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173069#discussion_r1307289858
X-GitHub-Login: cirkku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/colloid/default.nix b/pkgs/data/themes/colloid/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    runHook preInstall
> +    HOME=./tmp
> +    bash install.sh -d $out/share/themes -t all ${lib.optionalString (tweaks != []) "--tweaks " + builtins.toString tweaks}
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    jdupes -L -r $out/share

Hey! Sorry for keeping this PR open for no reason. I had to deal with real life things and forgot it entirely. There is already an alternative package for this theme in nixpkgs, so there is no need to keep this one around. I believe the reason I added the postInstall is only in the case of installing multiple copies of the theme, in which case some redundant files are removed. I may be wrong, but I believe it should not be applied at the original install script, as it is not opinionated about install locations and other configuration details, whereas with NixOS details about the installation can be reliably made. It should be possible to upstream changes to the install script, but those concerns should be directed to the maintainer of the current nixpkgs package, as it appears to use jdupes as well.
Regarding the depency on colloid icon theme. I believe it is only for the best visual experience and the theme works with alternative icon sets without issues at least in my personal use.
