From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: fix post start for module
Date: Mon, 18 Jul 2022 13:55:33 +0000
Message-ID: <181579.rc923402863@nixpkgs.nixlore.dev>
In-Reply-To: <181579.patch.7f55ee3a532e@nixpkgs.nixlore.dev>
References: <181579@nixpkgs.nixlore.dev> <181579.patch.7f55ee3a532e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181579#discussion_r923402863
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -201,7 +201,7 @@ in {
>        serviceConfig = {
>          ExecStart = "${cfg.package}/bin/netdata -P /run/netdata/netdata.pid -D -c /etc/netdata/netdata.conf";
>          ExecReload = "${pkgs.util-linux}/bin/kill -s HUP -s USR1 -s USR2 $MAINPID";
> -        ExecPostStart = ''while [ "$(netdatacli ping)" != pong ]; do sleep 0.5; done'';
> +        ExecStartPost = ''while [ "$(netdatacli ping)" != pong ]; do sleep 0.5; done'';

This broke netdata compeletely:
`systemd[3405029]: netdata.service: Failed at step EXEC spawning while: No such file or directory`
Temporary workaround: `systemd.services.netdata.serviceConfig.ExecStartPost = pkgs.lib.mkForce null;`
