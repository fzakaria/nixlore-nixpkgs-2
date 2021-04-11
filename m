From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "nixos/home-assistant: use override before overridePythonAttrs"
Date: Sun, 11 Apr 2021 22:18:17 +0000
Message-ID: <119191.rc611253522@nixpkgs.nixlore.dev>
In-Reply-To: <119191.patch.1d9f619311e9@nixpkgs.nixlore.dev>
References: <119191@nixpkgs.nixlore.dev> <119191.patch.1d9f619311e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119191#discussion_r611253522
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -188,9 +183,13 @@ in {
>      };
>  
>      package = mkOption {
> -      default = pkgs.home-assistant;
> +      default = pkgs.home-assistant.overridePythonAttrs (oldAttrs: {

This shouldn't use `overridePythonAttrs` because that breaks the `override` that occurs later.
