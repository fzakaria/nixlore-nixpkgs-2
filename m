From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: started when service can be pinged
Date: Thu, 14 Jul 2022 13:55:55 +0000
Message-ID: <176075.rc921185343@nixpkgs.nixlore.dev>
In-Reply-To: <176075.patch.7f025e2b343a@nixpkgs.nixlore.dev>
References: <176075@nixpkgs.nixlore.dev> <176075.patch.7f025e2b343a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176075#discussion_r921185343
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -201,6 +201,8 @@ in {
>        serviceConfig = {
>          ExecStart = "${cfg.package}/bin/netdata -P /run/netdata/netdata.pid -D -c /etc/netdata/netdata.conf";
>          ExecReload = "${pkgs.util-linux}/bin/kill -s HUP -s USR1 -s USR2 $MAINPID";
> +        ExecPostStart = ''while [ "$(netdatacli ping)" != pong ]; do sleep 0.5; done'';

`systemd[1]: /etc/systemd/system/netdata.service:29: Unknown key name 'ExecPostStart' in section 'Service', ignoring.`

It probably should be `ExecStartPost`, not `ExecPostStart`.
