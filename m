From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zinc: init at version 0.3.5
Date: Sun, 04 Dec 2022 21:44:37 +0000
Message-ID: <202764.rc1039034796@nixpkgs.nixlore.dev>
In-Reply-To: <202764.patch.18fc6612f571@nixpkgs.nixlore.dev>
References: <202764@nixpkgs.nixlore.dev> <202764.patch.18fc6612f571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202764#discussion_r1039034796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/zinc.nix b/nixos/modules/services/search/zinc.nix
> @@ -0,0 +1,110 @@
> [...]
> +        GIN_MODE = "release"; # https://github.com/zinclabs/zinc/blob/16ccff60aa361421e0075e44e47142986cedebe1/pkg/config/config.go#L121
> +      };
> +
> +      script = ''
> +        export ZINC_DATA_PATH=$STATE_DIRECTORY
> +        export ZINC_FIRST_ADMIN_PASSWORD="$(head -n1 ${escapeShellArg cfg.firstAdminPasswordFile})"
> +        if [[ $ZINC_FIRST_ADMIN_PASSWORD == "" ]]; then
> +          echo "ZINC_FIRST_ADMIN_PASSWORD is unset"

This should mention what to do.
