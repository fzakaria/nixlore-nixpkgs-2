From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Mon, 09 Oct 2023 18:24:25 +0000
Message-ID: <255547.rc1350658949@nixpkgs.nixlore.dev>
In-Reply-To: <255547.rc1350421919@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.rc1350421919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1350658949
X-GitHub-Login: Majiir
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

Is it preferred to include types like `int` that we can `toString`, or to leave such conversion up to the user? There are quite a few cases where numeric types or store paths are given as values.
