From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Tue, 16 Aug 2022 16:28:38 +0000
Message-ID: <161805.rc947002258@nixpkgs.nixlore.dev>
In-Reply-To: <161805.rc946753704@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev> <161805.rc946753704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#discussion_r947002258
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  # the only occurrence:
> +  # https://github.com/outline/outline/search?l=TypeScript&q=yarn
> +  patches = [ ./sequelize-command.patch ];
> +
> +  yarnOfflineCache = yarn2nix-moretea.importOfflineCache ./yarn.nix;
> +
> +  configurePhase = ''
> +    export HOME=$PWD/yarn_home

Is there a specific reason why mktemp is better? Yarn2nix does it like this as well:
https://github.com/NixOS/nixpkgs/blob/f6f3787c66e0a1ea4c97ce2647508d5d32f438cd/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix#L124-L125
