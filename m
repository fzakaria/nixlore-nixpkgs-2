From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Thu, 27 Jul 2023 00:12:48 +0000
Message-ID: <245511.rc1275598789@nixpkgs.nixlore.dev>
In-Reply-To: <245511.rc1275359211@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev> <245511.rc1275359211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#discussion_r1275598789
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fwenv.nix b/nixos/modules/hardware/fwenv.nix
> @@ -0,0 +1,65 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.hardware.fwenv;
> +in
> +
> +{
> +  options.hardware.fwenv = {

This is a complicated issue. This is not hardware, this is not the OS (NixOS), and is not *really* about the operating system boot.

~~So as far as namespacing, it's a non-trivial task :/.~~

* * *

EDIT: **Oh**, `programs.uboot-fwenv` is the correct namespace choice IMO.

I thought before reading that this would be about building an environment from NixOS (which would have been a huge can of worms to digest). No, it's about configuring the tool for use *imperatively somehow*.
