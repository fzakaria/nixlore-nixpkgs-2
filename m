From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olivetin: init at 2023.03.25
Date: Mon, 16 Oct 2023 18:10:34 +0000
Message-ID: <256045.rc1361086676@nixpkgs.nixlore.dev>
In-Reply-To: <256045.patch.50ecedaf8128@nixpkgs.nixlore.dev>
References: <256045@nixpkgs.nixlore.dev> <256045.patch.50ecedaf8128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256045#discussion_r1361086676
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/olivetin.nix b/nixos/modules/services/admin/olivetin.nix
> @@ -0,0 +1,62 @@
> [...]
> +        ExecStart = "${cfg.package}/bin/OliveTin -configdir='${cfg.dataDir}'";
> +        Restart = "on-failure";
> +      };
> +    };
> +
> +    networking.firewall = mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ 1340 ];
> +    };

```suggestion
    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ 1340 ];
```
