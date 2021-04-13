From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "nixos/home-assistant: use override before overridePythonAttrs"
Date: Tue, 13 Apr 2021 20:04:03 +0000
Message-ID: <119191.rc612740152@nixpkgs.nixlore.dev>
In-Reply-To: <119191.rc611253522@nixpkgs.nixlore.dev>
References: <119191@nixpkgs.nixlore.dev> <119191.rc611253522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119191#discussion_r612740152
X-GitHub-Login: sweber83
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

@mweinelt 
I agree with @dotlambda, overriding the default package with `overridePythonAttrs` already proved problematic here:
https://github.com/NixOS/nixpkgs/commit/f9bd8b1b7bda019a823e93a0ecb719e15ac620cb
I think we should use `overrideAttrs` instead, like you did initially:
https://github.com/NixOS/nixpkgs/commit/1050f1487b34270dd9e8f362f54a15f1f5e01d9f
