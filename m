From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Draft for overlays using flake.nix `outputs.flakeModule`
Date: Wed, 22 Mar 2023 04:38:33 +0000
Message-ID: <222155.rc1144220947@nixpkgs.nixlore.dev>
In-Reply-To: <222155.rc1144096479@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev> <222155.rc1144096479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155#discussion_r1144220947
X-GitHub-Login: LiGoldragon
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

Yep, the nixos module will have to be merged with this, to avoid duplication. It is indeed a big change, structurally, but you already did most of the discovering with flake-parts. Good catch on the name. I copied a lot from flake-parts, so will be putting you in the authors of the final squash.
