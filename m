From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Fri, 20 Jan 2023 14:28:23 +0000
Message-ID: <210666.rc1082612616@nixpkgs.nixlore.dev>
In-Reply-To: <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1082612616
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,238 @@
> +{
> +  config,
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +with lib; let

stylistic nitpicking for consistency with other modules:
```suggestion
{ config, pkgs, lib, ... }:

with lib;

let
```

(many new modules are also moving away from `with lib` to inheriting the functions they need into their own let because the stack of withs is searched *last* instead of in lexical scope order, but we'd argue that this is one of very few patterns of `with` that's not terrible)
