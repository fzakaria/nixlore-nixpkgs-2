From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add option to notify users about channel updates
Date: Wed, 16 Jun 2021 01:25:45 +0000
Message-ID: <126987.rc652279577@nixpkgs.nixlore.dev>
In-Reply-To: <126987.rc652278627@nixpkgs.nixlore.dev>
References: <126987@nixpkgs.nixlore.dev> <126987.rc652278627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126987#discussion_r652279577
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/notify-updates.nix b/nixos/modules/tasks/notify-updates.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +      serviceConfig.Type = "oneshot";
> +
> +      environment = config.nix.envVars // {
> +        inherit (config.environment.sessionVariables) NIX_PATH;
> +      };
> +
> +      path = with pkgs; [ coreutils curl libnotify ];

Thanks (i still have to properly test it beyond just copying the script into my config)
