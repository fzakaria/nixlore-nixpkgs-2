From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss: init at 1.18.1, tests and module
Date: Sat, 09 Apr 2022 00:01:46 +0000
Message-ID: <133035.rc846545146@nixpkgs.nixlore.dev>
In-Reply-To: <133035.rc685967900@nixpkgs.nixlore.dev>
References: <133035@nixpkgs.nixlore.dev> <133035.rc685967900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133035#discussion_r846545146
X-GitHub-Login: ryantm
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

This `Delete all but the "data" folder` thing seems scary. Perhaps you could use symlinks instead of copying.
