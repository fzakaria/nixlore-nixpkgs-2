From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Draft for overlays using flake.nix `outputs.flakeModule`
Date: Tue, 21 Mar 2023 23:51:12 +0000
Message-ID: <222155.rc1144096479@nixpkgs.nixlore.dev>
In-Reply-To: <222155.patch.2613e69a8342@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev> <222155.patch.2613e69a8342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155#discussion_r1144096479
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flakeModule.nix b/flakeModule.nix
> @@ -0,0 +1,51 @@
> +{ lib, config, system, ... }:
> +let
> +  inherit (lib) mkOption types;
> +
> +  nixpkgsOverlaySubmodule = types.mkOptionType {

It would be great to have this in `lib.types` instead of hidden away in a `let` binding.
That way we can also reuse the existing test infrastructure in `lib/tests/modules.sh` to test this type.
