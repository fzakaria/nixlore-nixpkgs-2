From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: Fix state directory
Date: Sat, 29 Apr 2023 22:21:15 +0000
Message-ID: <227687.rc1181135273@nixpkgs.nixlore.dev>
In-Reply-To: <227687.patch.22a1bea971b8@nixpkgs.nixlore.dev>
References: <227687@nixpkgs.nixlore.dev> <227687.patch.22a1bea971b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227687#discussion_r1181135273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -25,6 +25,31 @@ in
> [...]
> +          ${openvpn3}/bin/openvpn3-admin netcfg-service --config-set systemd-resolved yes
> +        ''
> +        else ''
> +          ${openvpn3}/bin/openvpn3-admin netcfg-service --config-unset systemd-resolved
> +          ${openvpn3}/bin/openvpn3-admin netcfg-service --config-set resolv-conf /etc/resolv.conf
> +        ''}
> +        service="$(busctl status net.openvpn.v3.netcfg | grep Unit=dbus | cut -d= -f2)"
> +        systemctl restart "$service"

If we order this correct, we should not require restarting openvpn3
