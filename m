From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add rtl_433 Prometheus exporter
Date: Sat, 29 Aug 2020 01:19:04 +0000
Message-ID: <96511.rc479589680@nixpkgs.nixlore.dev>
In-Reply-To: <96511.patch.b9750a9b5769@nixpkgs.nixlore.dev>
References: <96511@nixpkgs.nixlore.dev> <96511.patch.b9750a9b5769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96511#discussion_r479589680
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/rtl-sdr.nix b/nixos/modules/hardware/rtl-sdr.nix
> @@ -0,0 +1,22 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.hardware.rtl-sdr;
> +
> +in {
> +  options.hardware.rtl-sdr = {
> +    enable = lib.mkEnableOption {

This should be lib.mkEnableOption '' ... ''; (it doesn't take an attrset)
