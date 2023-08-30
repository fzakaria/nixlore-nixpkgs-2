From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: use composable service config options
Date: Wed, 30 Aug 2023 17:54:12 +0000
Message-ID: <252368.rc1310633394@nixpkgs.nixlore.dev>
In-Reply-To: <252368.patch.671f88b6d4ae@nixpkgs.nixlore.dev>
References: <252368@nixpkgs.nixlore.dev> <252368.patch.671f88b6d4ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252368#discussion_r1310633394
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -274,12 +274,9 @@ in
> [...]
>        '';
> -
> -      serviceConfig = {
> -        ExecStart = "${bindPkg.out}/sbin/named -u ${bindUser} ${optionalString cfg.ipv4Only "-4"} -c ${cfg.configFile} -f";
> -        ExecReload = "${bindPkg.out}/sbin/rndc -k '/etc/bind/rndc.key' reload";
> -        ExecStop = "${bindPkg.out}/sbin/rndc -k '/etc/bind/rndc.key' stop";
> -      };
> +      script = "${bindPkg.out}/sbin/named -u ${bindUser} ${optionalString cfg.ipv4Only "-4"} -c ${cfg.configFile} -f";

Be aware that, because you are calling `named` with the `-f` option, it means, that this script will run in the foreground. If you append something to this script, it will essentially wait until `named` stops, for example because of a SIGTERM signal and then run the appended lines. I would say, that that can cause some confusion.

In sysmted there is a notioni for prepending scripts with `ExecStartPre` . Could this help with your use-case?

https://man7.org/linux/man-pages/man5/systemd.service.5.html
