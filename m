From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: allow to specify haproxy package
Date: Tue, 01 Aug 2023 20:49:54 +0000
Message-ID: <246181.rc1281139390@nixpkgs.nixlore.dev>
In-Reply-To: <246181.patch.90da2c122347@nixpkgs.nixlore.dev>
References: <246181@nixpkgs.nixlore.dev> <246181.patch.90da2c122347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246181#discussion_r1281139390
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/haproxy.nix b/nixos/modules/services/networking/haproxy.nix
> @@ -70,15 +77,15 @@ with lib;
> [...]
>          ];
>          ExecStart = "/run/haproxy/haproxy -Ws -f /etc/haproxy.cfg -p /run/haproxy/haproxy.pid";
>          # support reloading
>          ExecReload = [
> -          "${pkgs.haproxy}/sbin/haproxy -c -f ${haproxyCfg}"
> -          "${pkgs.coreutils}/bin/ln -sf ${pkgs.haproxy}/sbin/haproxy /run/haproxy/haproxy"
> +          "${cfg.package}/sbin/haproxy -c -f ${haproxyCfg}"
> +          "${pkgs.coreutils}/bin/ln -sf ${cfg.package}/sbin/haproxy /run/haproxy/haproxy"

```suggestion
          "${pkgs.coreutils}/bin/ln -sf ${lib.getExe cfg.package} /run/haproxy/haproxy"
```
