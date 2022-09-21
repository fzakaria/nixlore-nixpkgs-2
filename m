From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] v2ray: 4.45.0 -> 5.1.0 and refactor
Date: Wed, 21 Sep 2022 07:51:08 +0000
Message-ID: <192196.rc976162246@nixpkgs.nixlore.dev>
In-Reply-To: <192196.patch.07a9b7b1d83f@nixpkgs.nixlore.dev>
References: <192196@nixpkgs.nixlore.dev> <192196.patch.07a9b7b1d83f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192196#discussion_r976162246
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2ray.nix b/nixos/modules/services/networking/v2ray.nix
> @@ -83,13 +83,11 @@ with lib;
> [...]
> -      };
> -    };
> +    environment.etc."v2ray/config.json".source = configFile;
> +
> +    systemd.packages = [ cfg.package ];
> +
> +    # Workaround: https://github.com/NixOS/nixpkgs/issues/81138
> +    systemd.services.v2ray.wantedBy = [ "multi-user.target" ];

Would the service still be restarted/reloaded on configuration changes with this approach? Maybe a reloadTrigger has to be added.
