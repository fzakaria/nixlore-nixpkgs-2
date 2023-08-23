From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Wed, 23 Aug 2023 09:07:00 +0000
Message-ID: <249502.rc1302718999@nixpkgs.nixlore.dev>
In-Reply-To: <249502.patch.8b5b7def9153@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev> <249502.patch.8b5b7def9153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#discussion_r1302718999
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

Can we just exit nornally (or with a specific return code) then let systemd itself do the restart. See [`RestartForceExitStatus`](https://www.freedesktop.org/software/systemd/man/systemd.service.html#RestartForceExitStatus=)

Edit: sadly it does not work with `ExecStartPost`
