From: "nixf-tidy-review" <nixf-tidy-review@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Sun, 28 Jul 2024 06:25:34 +0000
Message-ID: <219942.rc1694105309@nixpkgs.nixlore.dev>
In-Reply-To: <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1694105309
X-GitHub-Login: nixf-tidy-review
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/druid/default.nix b/nixos/modules/services/cluster/druid/default.nix
> @@ -0,0 +1,289 @@
> [...]
> +            };
> +          };
> +
> +          tmpfiles.rules = concatMap (x: [ "d ${x} 0755 druid druid" ])
> +            (cfg.commonTmpDirs ++ tmpDirs);
> +        };
> +        networking.firewall.allowedTCPPorts =
> +          mkIf ((attrByPath [ "openFirewall" ] false serviceOptions))

redundant parentheses
