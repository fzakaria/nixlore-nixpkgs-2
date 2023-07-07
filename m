From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Fri, 07 Jul 2023 22:16:54 +0000
Message-ID: <242098.rc1256552807@nixpkgs.nixlore.dev>
In-Reply-To: <242098.patch.a1d0ee8c5054@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev> <242098.patch.a1d0ee8c5054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#discussion_r1256552807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -11,16 +11,20 @@ let
> [...]
>        { config, lib, pkgs, modulesPath, ... }:
> 
>        { imports =
>            [ ./hardware-configuration.nix
> -            <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
> +            ${if flake
> +              then "" # Still included, but via installer/flake.nix
> +              else "<nixpkgs/nixos/modules/testing/test-instrumentation.nix>"}

```suggestion
            ${# Still included, but via installer/flake.nix
            lib.optionalString (!flake) "<nixpkgs/nixos/modules/testing/test-instrumentation.nix>"}
```
