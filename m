From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss: init at 1.18.1, tests and module
Date: Tue, 10 Aug 2021 12:27:09 +0000
Message-ID: <133035.rc685967900@nixpkgs.nixlore.dev>
In-Reply-To: <133035.patch.dc6c42433f94@nixpkgs.nixlore.dev>
References: <133035@nixpkgs.nixlore.dev> <133035.patch.dc6c42433f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133035#discussion_r685967900
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -0,0 +1,122 @@
> [...]
> +        # Copy the user data template directory
> +        cp -vr ${pkgs.freshrss}/data .
> +
> +        # Remove do-install.txt if we're already set up
> +        if test -e data/config.php; then
> +          rm data/do-install.txt
> +        fi
> +      '';

If I recall correctly it was possible to separate immutable code from variable state data. Setting a value for `DATA_PATH` in `constants.local.php` seemed to work for me, IIRC:

https://github.com/NixOS/nixpkgs/pull/77354/files#diff-3d624f87a5260006049b30c890415dc4b377695be2d403382b5809be573717daR14
