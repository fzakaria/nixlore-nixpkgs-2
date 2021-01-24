From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Sun, 24 Jan 2021 19:59:32 +0000
Message-ID: <109561.rc563341766@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc562226775@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc562226775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r563341766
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

Ah, you're right. I simplified the code a bit thank to this, now you have to pass in both. I think you can use your own private_key not related to TLS.

Is there a way to make the option generateTls (the new one I just pushed) depend on tlsKey and tlsCert being non-null? I think the way i have it now, it will silently fail (but not error).
