From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata module: fix ExecStartPost
Date: Mon, 18 Jul 2022 19:52:02 +0000
Message-ID: <181976.rc923798745@nixpkgs.nixlore.dev>
In-Reply-To: <181976.patch.0b9bfa4db19a@nixpkgs.nixlore.dev>
References: <181976@nixpkgs.nixlore.dev> <181976.patch.0b9bfa4db19a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181976#discussion_r923798745
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -201,7 +201,9 @@ in {
>        serviceConfig = {
>          ExecStart = "${cfg.package}/bin/netdata -P /run/netdata/netdata.pid -D -c /etc/netdata/netdata.conf";
>          ExecReload = "${pkgs.util-linux}/bin/kill -s HUP -s USR1 -s USR2 $MAINPID";
> -        ExecStartPost = ''while [ "$(netdatacli ping)" != pong ]; do sleep 0.5; done'';
> +        ExecStartPost = pkgs.writeScript "wait-for-netdata-up" ''

Still broken...
`systemd[3487291]: netdata.service: Failed at step EXEC spawning /nix/store/fkfp1bbpc8dzyhim5cj48wd9p9gkhk7m-wait-for-netdata-up: Exec format error`
