From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronsd: init module and package
Date: Mon, 11 Sep 2023 18:57:41 +0000
Message-ID: <253610.rc1321957253@nixpkgs.nixlore.dev>
In-Reply-To: <253610.patch.d093ce26be24@nixpkgs.nixlore.dev>
References: <253610@nixpkgs.nixlore.dev> <253610.patch.d093ce26be24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253610#discussion_r1321957253
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronsd.nix b/nixos/modules/services/networking/zeronsd.nix
> @@ -0,0 +1,119 @@
> [...]
> +          User = "zeronsd";
> +          Group = "zeronsd";
> +          AmbientCapabilities = "cap_net_bind_service";
> +        };
> +      };
> +    }) cfg.servedNetworks);
> +
> +    environment.systemPackages = [ cfg.package ];

Is there any reason to ever call that by hand?
