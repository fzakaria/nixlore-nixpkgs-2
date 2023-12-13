From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Wed, 13 Dec 2023 20:49:58 +0000
Message-ID: <245005.rc1425870260@nixpkgs.nixlore.dev>
In-Reply-To: <245005.rc1425864971@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev> <245005.rc1425864971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#discussion_r1425870260
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -0,0 +1,73 @@
> +{ config
> +, lib
> +, pkgs
> +, ...
> +}:
> +let
> +  inherit (lib.modules) mkDefault mkIf;
> +  inherit (lib.options) mkEnableOption mkPackageOption;

Interesting. I always thought this would be the more precise way to go about it, while `lib.<fn>` is just more convenient. But I guess my way would cause issues if these functions ever get moved
