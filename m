From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Mon, 09 Oct 2023 14:58:21 +0000
Message-ID: <255547.rc1350421919@nixpkgs.nixlore.dev>
In-Reply-To: <255547.patch.9d6e6e18bccb@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.patch.9d6e6e18bccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1350421919
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -460,6 +460,94 @@ let
> [...]
> +
> +                    Escaping rules for spaces and square brackets are automatically applied.
> +
> +                    {option}`settings` are automatically added as {option}`args`. It's recommended to use the {option}`settings` option whenever possible so that arguments can be overridden.
> +                  '';
> +                };
> +                settings = mkOption {
> +                  type = types.attrs;

`types.attrs` is not recommended because its merging and checking behavior is fairly arbitrary. You should be able to use `attrsOf (nullOr (either bool str))` instead.
