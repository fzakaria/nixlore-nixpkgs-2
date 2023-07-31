From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Mon, 31 Jul 2023 14:36:57 +0000
Message-ID: <246253.rc1279398931@nixpkgs.nixlore.dev>
In-Reply-To: <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev> <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253#discussion_r1279398931
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/dcgm.nix b/nixos/modules/services/monitoring/dcgm.nix
> @@ -0,0 +1,208 @@
> [...]
> +      default = false;
> +      description = lib.mdDoc ''
> +        Open the firewall for the port.
> +      '';
> +    };
> +  };
> +
> +  config = mkMerge [

I think these should be functionally the same:

```nix
config = mkMerge [
  (mkIf cfg.enable {
    ...
  })
  (mkIf (cfg.enable && cfg.openFirewall) {
    networking.firewall.allowedTCPPorts = [cfg.port];
  })
];
```

and

```nix
config = mkIf cfg.enable {
  ...
  
  networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
};
```
