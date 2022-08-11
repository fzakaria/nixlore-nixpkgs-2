From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Thu, 11 Aug 2022 02:13:36 +0000
Message-ID: <169116.rc943048224@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.3cb9534df649@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.3cb9534df649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r943048224
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1979,7 +1962,30 @@ in
> [...]
> +        restartTriggers = map (x: x.source) (attrValues (unitFiles config.systemd.network)) ++ [
> +          config.environment.etc."systemd/networkd.conf".source
> +        ];
> +      };
> +
> +      systemd.services.systemd-networkd.aliases = [ "dbus-org.freedesktop.network1.service" ];
>  
>        networking.iproute2 = mkIf (cfg.config.addRouteTablesToIPRoute2 && cfg.config.routeTables != { }) {

It seems like `cfg` doesn't exist here? I get an error when I try to use this:

```
error: undefined variable 'cfg'
         1994|
         1995|       networking.iproute2 = mkIf (cfg.config.addRouteTablesToIPRoute2 && cfg.config.routeTables != { }) {
             |                                   ^
         1996|         enable = mkDefault true;
```
