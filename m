From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: use composable service config options
Date: Thu, 31 Aug 2023 11:03:26 +0000
Message-ID: <252368.rc1311465138@nixpkgs.nixlore.dev>
In-Reply-To: <252368.rc1310633394@nixpkgs.nixlore.dev>
References: <252368@nixpkgs.nixlore.dev> <252368.rc1310633394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252368#discussion_r1311465138
X-GitHub-Login: ghost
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

I don’t really need the `script` option to allow prepending/appending, I mostly changed that to be consistent with the other two. The main option I want changed is `ExecStop` to `preStop` so I can prepend a “freeze” before bind exits. Currently if I try to do this I have to use `mkForce` and copy the existing stop script into my config: https://git.averywinters.org/avery/home/src/commit/582efb553711807a7ec99eafaf63000114688810/amsterdam/configuration.nix#L283
