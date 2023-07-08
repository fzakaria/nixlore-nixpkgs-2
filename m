From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Sat, 08 Jul 2023 18:51:52 +0000
Message-ID: <242098.rc1257335710@nixpkgs.nixlore.dev>
In-Reply-To: <242098.rc1256552807@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev> <242098.rc1256552807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#discussion_r1257335710
X-GitHub-Login: roberth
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

This removes the value that's referred to, making the comment hard to understand.
