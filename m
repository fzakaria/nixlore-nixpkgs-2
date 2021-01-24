From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Sun, 24 Jan 2021 18:00:43 +0000
Message-ID: <109561.rc563327495@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc562226775@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc562226775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r563327495
X-GitHub-Login: infinisil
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

I guess you meant to say
> The reason was that cfg.tls_cert is both the path to the key you want to generate or the one provided by the user

But I'm still very confused about this explanation. How about adding an explanation for how it works to the `tlsCert`, `tlsKey` and/or `generatePrivateKey` options?

I think such a service is valuable if it reduces the need for manual interaction.
