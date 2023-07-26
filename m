From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Wed, 26 Jul 2023 19:40:40 +0000
Message-ID: <245511.rc1275410714@nixpkgs.nixlore.dev>
In-Reply-To: <245511.rc1275359211@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev> <245511.rc1275359211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#discussion_r1275410714
X-GitHub-Login: Cynerd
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

`hardware` contains support for access to some hardware specific peripheries, as far as I can see. This is access to the some MTD device (commonly NOR) for U-Boot. The second place I was thinking about placing this was `boot` but honestly this is up to discussion.

`fwenv` comes from the file name, nothing more, nothing less. It might be more beneficial to name it `uboot.fwenv` or something like that if you want to explicitly relate that to U-Boot. In such case the `boot.uboot.env` path looks pretty nice.
