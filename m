From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 21 Jan 2021 22:42:34 +0000
Message-ID: <109561.rc562245553@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc562226775@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc562226775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r562245553
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,179 @@
> [...]
> +        };
> +      };
> +    }
> +    )
> +    (lib.mkIf
> +      (cfg.enable &&
> +        cfg.generate_private_key == true || cfg.tls_cert != null ||
> +        cfg.tls_key != null)

The reason was that cfg.tls_cert is both the path to the key you want to generate. So you need to have the path not be null so the matrix-dendrite-keygen service puts the key where matrix-dendrite-service then reads it from (using cfg.tls_cert). When generate_private_key is false, cfg.tls_cert points to the path of your provided key. I'm not super happy with how it currently is, and am leaning a bit towards just removing the key generation service.
