From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Wed, 26 Jul 2023 19:37:26 +0000
Message-ID: <177272.rc1275407166@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1275407166
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -25,11 +25,18 @@ let
> [...]
> +    # see also https://github.com/NixOS/nixpkgs/pull/207187
>      warnings = mkOption {
>        type = types.listOf types.str;
>        default = [];
>        internal = true;
>      };
> +    assertions = mkOption {
> +      type = types.listOf types.unspecified;

Don't use `types.unspecified`, also because it has poor merge semantics. `types.raw` or `types.anything` instead. Or better: Specify the full type
