From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ivpn{,-service}: 3.10.0 -> 3.10.15, init ivpn module
Date: Tue, 18 Apr 2023 15:08:23 +0000
Message-ID: <226514.rc1170183603@nixpkgs.nixlore.dev>
In-Reply-To: <226514.patch.c2f7d50aa902@nixpkgs.nixlore.dev>
References: <226514@nixpkgs.nixlore.dev> <226514.patch.c2f7d50aa902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226514#discussion_r1170183603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ivpn/default.nix b/pkgs/tools/networking/ivpn/default.nix
> @@ -31,16 +40,58 @@ builtins.mapAttrs (pname: attrs: buildGoModule (attrs // rec {
> [...]
> +      install -Dm700 $src/daemon/References/Linux/etc/client.down "$out/etc/client.down"
> +      install -Dm700 $src/daemon/References/Linux/etc/client.up "$out/etc/client.up"
> +      install -Dm700 $src/daemon/References/Linux/etc/firewall.sh "$out/etc/firewall.sh"
> +      install -Dm700 $src/daemon/References/Linux/etc/splittun.sh "$out/etc/splittun.sh"
> +      install -Dm600 $src/daemon/References/common/etc/servers.json "$out/etc/servers.json"
> +      install -Dm400 $src/daemon/References/common/etc/ca.crt "$out/etc/ca.crt"
> +      install -Dm400 $src/daemon/References/common/etc/ta.key "$out/etc/ta.key"
> +      install -Dm400 $src/daemon/References/common/etc/dnscrypt-proxy-template.toml "$out/etc/dnscrypt-proxy-template.toml"

We can't just wildcard copy the files?
