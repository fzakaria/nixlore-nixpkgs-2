From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: add kernel module msr
Date: Wed, 17 Nov 2021 20:00:01 +0000
Message-ID: <146422.rc751592121@nixpkgs.nixlore.dev>
In-Reply-To: <146422.rc751560367@nixpkgs.nixlore.dev>
References: <146422@nixpkgs.nixlore.dev> <146422.rc751560367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146422#discussion_r751592121
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
> @@ -51,14 +51,15 @@ with lib;
> [...]
>      systemd.services.xmrig = {
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
>        description = "XMRig Mining Software Service";
>        serviceConfig = {
>          ExecStartPre = "${cfg.package}/bin/xmrig --config=${configFile} --dry-run";
>          ExecStart = "${cfg.package}/bin/xmrig --config=${configFile}";
> -        DynamicUser = true;

IMO, if someone wants to harden its system NixOS offer tools for it already (you can always add something like `systemd.services.xmrig.serviceConfig.DynamicUser = true;` directly to your config).

Unless we have some kinda of policy for service hardening, I am fine with this change.
