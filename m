From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Wed, 23 Aug 2023 09:43:08 +0000
Message-ID: <249502.rc1302763144@nixpkgs.nixlore.dev>
In-Reply-To: <249502.rc1302718999@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev> <249502.rc1302718999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#discussion_r1302763144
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

I've already tried realizing it using systemd alone, but I've not found a working configuration. The main issue is that RestartForceExitStatus only works when the main process exits with that status, and not pre or post scripts:

> Takes a list of exit status definitions that, when returned by the main service process [...]
