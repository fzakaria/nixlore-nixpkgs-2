From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Fri, 01 Oct 2021 14:26:17 +0000
Message-ID: <136039.rc720294670@nixpkgs.nixlore.dev>
In-Reply-To: <136039.rc706845718@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev> <136039.rc706845718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#discussion_r720294670
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
> @@ -0,0 +1,73 @@
> [...]
> +        Group = cfg.group;
> +        ExecStart = "${pkgs.prowlarr}/bin/Prowlarr -nobrowser -data='${cfg.dataDir}'";
> +        Restart = "on-failure";
> +      };
> +    };
> +
> +    networking.firewall = mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ 9696 ];

Hah, yeah I wish NixOS firewalls were different. I am toying with a single nftables module in my configs instead of the builtin firewall. I understand how the builtin firewall works, but I want my rules to be really clear when I query them, and not have a ton of empty NixOS-specific chains.
