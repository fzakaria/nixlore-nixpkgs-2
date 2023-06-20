From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pcscd: suggest yubikey-personalization, fix restartTriggers
Date: Tue, 20 Jun 2023 16:57:56 +0000
Message-ID: <238474.rc1235550971@nixpkgs.nixlore.dev>
In-Reply-To: <238474.patch.74808f169cf1@nixpkgs.nixlore.dev>
References: <238474@nixpkgs.nixlore.dev> <238474.patch.74808f169cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238474#discussion_r1235550971
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
> @@ -60,7 +54,7 @@ in
>  
>      systemd.services.pcscd = {
>        environment.PCSCLITE_HP_DROPDIR = pluginEnv;
> -      restartTriggers = [ "/etc/reader.conf" ];
> +      restartTriggers = [ cfgFile ];

Since `cfgFile` is used in `serviceConfig.ExecStart`, there is no need to add it to `restartTriggers`.
