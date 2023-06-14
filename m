From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Wed, 14 Jun 2023 13:00:14 +0000
Message-ID: <221318.rc1229582532@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1228255553@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1228255553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1229582532
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -151,13 +162,45 @@ in {
> [...]
> +      extras = mkOption {
> +        type = types.listOf (types.enum (lib.attrNames cfg.package.optional-dependencies));
> +        default = [
> +          "postgres"
> +          "systemd"
> +          "url-preview"
> +          "user-search"
> +        ];

Extracted the defaults into a separate list and used it as the default in the option (so there will be no errors about it being unset) and `mkDefault`ed it within `config`.
