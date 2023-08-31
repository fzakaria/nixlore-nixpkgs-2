From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: use composable service config options
Date: Thu, 31 Aug 2023 11:07:38 +0000
Message-ID: <252368.rc1311469098@nixpkgs.nixlore.dev>
In-Reply-To: <252368.rc1310633394@nixpkgs.nixlore.dev>
References: <252368@nixpkgs.nixlore.dev> <252368.rc1310633394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252368#discussion_r1311469098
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

And looking at how these new options get translated, it looked to me like `script` populates `ExecStart`, `reload` for `ExecReload` and `preStop` for `ExecStop`.

https://github.com/NixOS/nixpkgs/blob/2dc5c6ef045ad396ca0e6cce0258108541c78d5b/nixos/lib/systemd-unit-options.nix#L404
