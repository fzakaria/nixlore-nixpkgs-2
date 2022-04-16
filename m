From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sat, 16 Apr 2022 19:55:19 +0000
Message-ID: <153072.rc851665421@nixpkgs.nixlore.dev>
In-Reply-To: <153072.rc841136018@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.rc841136018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r851665421
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
> @@ -0,0 +1,233 @@
> [...]
> +        source = "${nxserver}/NX/bin/nxexec.orig";
> +        owner = "root";
> +        group = "root";
> +        setuid = true;
> +      };
> +    };
> +
> +    networking.firewall.allowedTCPPorts = mkIf (cfg.openFirewall) [4000];

There's no standard yet: https://github.com/NixOS/rfcs/pull/101
