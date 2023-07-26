From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Wed, 26 Jul 2023 14:22:34 +0000
Message-ID: <234615.rc1275037197@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1233339335@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1233339335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1275037197
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -3,12 +3,94 @@
> [...]
> +      databases = lib.mkOption {
> +        type = with lib.types; listOf (oneOf [
> +          path
> +          package
> +          (submodule {
> +            options = {
> +              keyfiles = lib.mkOption {
> +                type = with lib.types; listOf (oneOf [ path package ]);

The keyfiles are checked that they can be compiled.
