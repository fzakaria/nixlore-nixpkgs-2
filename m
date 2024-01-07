From: "RaHoni" <RaHoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: add DNS options
Date: Sun, 07 Jan 2024 19:13:36 +0000
Message-ID: <247300.rc1444057539@nixpkgs.nixlore.dev>
In-Reply-To: <247300.patch.4764706f0ba2@nixpkgs.nixlore.dev>
References: <247300@nixpkgs.nixlore.dev> <247300.patch.4764706f0ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247300#discussion_r1444057539
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -234,7 +258,7 @@ in
>  
>      # Open the chosen ports for UDP.
>      networking.firewall.allowedUDPPorts =
> -      unique (mapAttrsToList (netName: netCfg: netCfg.listen.port) enabledNetworks);
> +      unique (flatten (mapAttrsToList (netName: netCfg: [netCfg.listen.port] ++ optional (netCfg.serveDns) netCfg.dns.port) enabledNetworks));

```suggestion
assertions =
      [ { assertion = !(!netcfg.isLighthouse && netcfg.serverDns)
          message = "serveDns needs isLighthouse to be true";
        }
      ];
```
