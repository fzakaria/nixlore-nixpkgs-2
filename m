From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Wed, 23 Aug 2023 09:44:57 +0000
Message-ID: <249502.rc1302765298@nixpkgs.nixlore.dev>
In-Reply-To: <249502.rc1302718999@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev> <249502.rc1302718999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#discussion_r1302765298
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -111,58 +448,38 @@ in
>            "admin-password:${cfg.provision.initialSetup.passwordFile}"
>            "admin-token:${cfg.provision.initialSetup.tokenFile}"
>          ];
> +
> +        ExecStartPost = mkIf cfg.provision.enable (
> +          [provisioningScript] ++
> +          # Only the restarter runs with elevated privileges
> +          optional anyAuthDefined "+${restarterScript}"

Grepped for systemctl in `nixos/modules` and found a vast number of invocations, guess that's ok. Just many of them hardcode the path to systemctl as `/run/current-system/systemd/bin/systemctl`
