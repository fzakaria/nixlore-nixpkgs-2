From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: Fix state directory
Date: Sat, 29 Apr 2023 22:20:27 +0000
Message-ID: <227687.rc1181135218@nixpkgs.nixlore.dev>
In-Reply-To: <227687.patch.22a1bea971b8@nixpkgs.nixlore.dev>
References: <227687@nixpkgs.nixlore.dev> <227687.patch.22a1bea971b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227687#discussion_r1181135218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -25,6 +25,31 @@ in
> [...]
> +
> +    systemd.services.openvpn3-netcfg-setup = {
> +      description = "Generate openvpn3 configuration";
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig.Type = "oneshot";
> +      script = with pkgs; ''
> +        ${openvpn3}/bin/openvpn3-admin init-config --write-configs

We should add a package option and use openvpn3 from that
