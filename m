From: "dominikh" <dominikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autobrr: add package/module/test for the application autobrr
Date: Wed, 01 Nov 2023 13:31:48 +0000
Message-ID: <239107.rc1378807785@nixpkgs.nixlore.dev>
In-Reply-To: <239107.patch.ec819ab58ac9@nixpkgs.nixlore.dev>
References: <239107@nixpkgs.nixlore.dev> <239107.patch.ec819ab58ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239107#discussion_r1378807785
X-GitHub-Login: dominikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
> @@ -0,0 +1,106 @@
> [...]
> +        locations."/api" = {
> +          proxyPass = "http://127.0.0.1:7474";
> +        };
> +      };
> +    };
> +
> +    networking.firewall = mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ 7575 ];

The default port of autobrr seems to be 7474, not 7575.
