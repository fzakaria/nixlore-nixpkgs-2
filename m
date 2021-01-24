From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Sun, 24 Jan 2021 19:43:53 +0000
Message-ID: <109561.rc563339810@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc562226775@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc562226775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r563339810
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

Hmm, doesn't the TLS key and cert have some relation between them? Like, the cert needs to be derived from the key, so it doesn't make any sense to generate a key but have a fixed cert not depending on the key? And is the private key in any way related?

Also, in the current module you'll get a `null` error when setting `generateTls{Key,Cert} = true` but not setting `tls{Key,Cert}` to non-null.
