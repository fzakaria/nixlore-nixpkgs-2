From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Promote allowUnfreePredicate in remediation message
Date: Fri, 05 Jun 2020 21:17:22 +0000
Message-ID: <89564.rc436168346@nixpkgs.nixlore.dev>
In-Reply-To: <89564.patch.f6650152bdf3@nixpkgs.nixlore.dev>
References: <89564@nixpkgs.nixlore.dev> <89564.patch.f6650152bdf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89564#discussion_r436168346
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -80,14 +80,41 @@ let
> [...]
> +            "package-name-to-whitelist"
> +          ];
> +        }
> +
> +      in configuration.nix to override this.
> +
> +      b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
> +        { allowUnfree = true; }

or by setting the environment-variable `NIXPKGS_ALLOW_UNFREE=1`, which especially useful when unfree packages are required only occasionally with `nix search`, `nix run` or `nix-shell`.
