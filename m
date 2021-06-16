From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add option to notify users about channel updates
Date: Wed, 16 Jun 2021 01:22:36 +0000
Message-ID: <126987.rc652278627@nixpkgs.nixlore.dev>
In-Reply-To: <126987.patch.1829915fd439@nixpkgs.nixlore.dev>
References: <126987@nixpkgs.nixlore.dev> <126987.patch.1829915fd439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126987#discussion_r652278627
X-GitHub-Login: SuperSandro2000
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

```suggestion
      path = with pkgs; [ coreutils curl gnused libnotify ];
```
