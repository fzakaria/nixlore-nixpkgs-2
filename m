From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prosody: add config check option
Date: Fri, 13 Oct 2023 11:46:16 +0000
Message-ID: <260551.rc1358153662@nixpkgs.nixlore.dev>
In-Reply-To: <260551.rc1358135155@nixpkgs.nixlore.dev>
References: <260551@nixpkgs.nixlore.dev> <260551.rc1358135155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260551#discussion_r1358153662
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -755,106 +840,17 @@ in
> [...]
> -          enabled = ${boolToString v.enabled};
> -          ${ optionalString (v.ssl != null) (createSSLOptsStr v.ssl) }
> -          ${ v.extraConfig }
> -        '') cfg.virtualHosts) }
> -    '';
> +    environment.etc."prosody/prosody.cfg.lua".source = if cfg.checkConfig then
> +      pkgs.runCommandLocal "prosody.cfg.lua-checked" {
> +        nativeBuildInputs = [ cfg.package ];

- https://github.com/NixOS/nixpkgs/blob/bd1cde45c77891214131cbbea5b1203e485a9d51/nixos/modules/config/nix.nix#L108
- https://github.com/NixOS/nixpkgs/blob/bd1cde45c77891214131cbbea5b1203e485a9d51/nixos/modules/services/databases/postgresql.nix#L492

here are two examples that come to mind
