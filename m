From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Wed, 23 Aug 2023 09:45:47 +0000
Message-ID: <249502.rc1302766371@nixpkgs.nixlore.dev>
In-Reply-To: <249502.rc1302718999@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev> <249502.rc1302718999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#discussion_r1302766371
X-GitHub-Login: oddlama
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

And the influxdb service absorbs all signals except for SIGTERM, which I don't want to use for restarting because systemd also uses it to signal the service to exit. So if the service should be stopped, it would first be restarted and then killed after a timeout with SIGKILL. That's why I finally opted to do `systemctl restart influxdb2`, because it just was the only solution I found that doesn't mess with normal behavior.
