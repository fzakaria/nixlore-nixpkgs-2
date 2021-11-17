From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: add kernel module msr
Date: Wed, 17 Nov 2021 20:34:05 +0000
Message-ID: <146422.rc751615028@nixpkgs.nixlore.dev>
In-Reply-To: <146422.rc751605021@nixpkgs.nixlore.dev>
References: <146422@nixpkgs.nixlore.dev> <146422.rc751605021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146422#discussion_r751615028
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
> @@ -51,14 +51,19 @@ with lib;
> [...]
>        serviceConfig = {
>          ExecStartPre = "${cfg.package}/bin/xmrig --config=${configFile} --dry-run";
>          ExecStart = "${cfg.package}/bin/xmrig --config=${configFile}";
> -        DynamicUser = true;
> +        PrivateTmp = true;
> +        ProtectHome = true;
> +        ProtectSystem = "strict";
> +        NoNewPrivileges = true;

I tested all options individually and removing `PrivateDevices = true;` made it work again. So I guess we only need to remove this one!
