From: "AberDerBart" <AberDerBart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpdscheduler: init at 1.0.0, nixos/mpdscheduler: init
Date: Tue, 01 Sep 2020 06:53:22 +0000
Message-ID: <96838.rc480890302@nixpkgs.nixlore.dev>
In-Reply-To: <96838.rc480359562@nixpkgs.nixlore.dev>
References: <96838@nixpkgs.nixlore.dev> <96838.rc480359562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96838#discussion_r480890302
X-GitHub-Login: AberDerBart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpdscheduler.nix b/nixos/modules/services/audio/mpdscheduler.nix
> @@ -0,0 +1,59 @@
> +{ config, lib, pkgs, ... }:
> +with lib;
> +let 
> +  cfg = config.services.mpdscheduler;
> +in {
> +  options.services.mpdscheduler = {
> +    enable = mkEnableOption "mpdscheduler service";
> +    host = mkOption {

Good point. Passwords are not mandatory for remote hosts, but are supported by `mpd`.
it is not supported upstream in `mpdscheduler` yet, but I will have a look at it.
