From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Wed, 14 Jun 2023 12:05:24 +0000
Message-ID: <221318.rc1229496740@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1228255553@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1228255553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1229496740
X-GitHub-Login: Ma27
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

`lib.mkOptionDefault` (lower prio than `lib.mkDefault`) to be precise.


Personally I'd prefer to list the defaults in `defaultText` and add them in the `config` section. That way it's actually additive and if you want something completely different, you can still use `mkForce`.
