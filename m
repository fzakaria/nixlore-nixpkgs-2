From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Wed, 13 Apr 2022 17:06:26 +0000
Message-ID: <153072.rc849710703@nixpkgs.nixlore.dev>
In-Reply-To: <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r849710703
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
> @@ -0,0 +1,314 @@
> [...]
> +        source = "${cfg.package}/NX/bin/nxexec.orig";
> +        owner = "root";
> +        group = "root";
> +        setuid = true;
> +      };
> +    };
> +
> +    networking.firewall.allowedTCPPorts = lib.mkIf (cfg.openFirewall) [4000];

Please use the port defined in the configuration options here
