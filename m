From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transfer-sh: init at 1.6.0
Date: Mon, 26 Jun 2023 13:32:52 +0000
Message-ID: <239916.rc1242201106@nixpkgs.nixlore.dev>
In-Reply-To: <239916.patch.19f60c1f9841@nixpkgs.nixlore.dev>
References: <239916@nixpkgs.nixlore.dev> <239916.patch.19f60c1f9841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239916#discussion_r1242201106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/transfer-sh.nix b/nixos/modules/services/misc/transfer-sh.nix
> @@ -0,0 +1,434 @@
> [...]
> +            TLS_PRIVATE_KEY = cfg.TLS_PRIVATE_KEY;
> +            FORCE_HTTPS = cfg.FORCE_HTTPS;
> +          }
> +          else { });
> +
> +      };
> +      networking.firewall.allowedTCPPorts = [ cfg.LISTENER cfg.PROFILE_LISTENER ]
> +        ++ (if cfg.TLS_LISTENER != null then [ cfg.TLS_LISTENER ] else [ ]);

```suggestion
        ++ lib.optional (cfg.TLS_LISTENER != null) cfg.TLS_LISTENER;
```
