From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: add DNS options
Date: Sat, 13 Jan 2024 22:58:44 +0000
Message-ID: <247300.rc1451617844@nixpkgs.nixlore.dev>
In-Reply-To: <247300.patch.4764706f0ba2@nixpkgs.nixlore.dev>
References: <247300@nixpkgs.nixlore.dev> <247300.patch.4764706f0ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247300#discussion_r1451617844
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -234,8 +258,12 @@ in
>  
>      # Open the chosen ports for UDP.
>      networking.firewall.allowedUDPPorts =
> -      unique (mapAttrsToList (netName: netCfg: netCfg.listen.port) enabledNetworks);
> -
> +      unique (flatten (mapAttrsToList (netName: netCfg: [netCfg.listen.port] ++ optional (netCfg.serveDns) netCfg.dns.port) enabledNetworks));
> +assertions =
> +      [ { assertion = !(!netcfg.isLighthouse && netcfg.serverDns)

I think we should add a dns.openFirewall boolean flag that enables this behavior.
