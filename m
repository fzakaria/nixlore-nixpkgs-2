From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmagent: init at 1.82.0
Date: Wed, 12 Oct 2022 19:05:42 +0000
Message-ID: <195205.rc993806713@nixpkgs.nixlore.dev>
In-Reply-To: <195205.patch.28d2fcc400c2@nixpkgs.nixlore.dev>
References: <195205@nixpkgs.nixlore.dev> <195205.patch.28d2fcc400c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195205#discussion_r993806713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vmagent.nix b/nixos/modules/services/monitoring/vmagent.nix
> @@ -0,0 +1,107 @@
> [...]
> +        description = "vmagent daemon user";
> +        home = cfg.dataDir;
> +        isSystemUser = true;
> +      };
> +    };
> +
> +    # Open firewall if option is set to do so.
> +    networking.firewall.allowedTCPPorts = mkIf (cfg.openFirewall) [ 8429 ];

```suggestion
    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ 8429 ];
```
