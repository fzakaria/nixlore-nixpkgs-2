From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/clamav-unofficial-sigs: init at 7.2
Date: Tue, 15 Dec 2020 13:35:57 +0000
Message-ID: <106453.rc543345583@nixpkgs.nixlore.dev>
In-Reply-To: <106453.rc540542713@nixpkgs.nixlore.dev>
References: <106453@nixpkgs.nixlore.dev> <106453.rc540542713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106453#discussion_r543345583
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/clamav-unofficial-sigs.nix b/nixos/modules/services/security/clamav-unofficial-sigs.nix
> @@ -0,0 +1,87 @@
> +{ config, lib, pkgs, ... }:
> +with lib;
> +let
> +  cfg = config.services.clamav-unofficial-sigs;
> +in {
> +  options.services.clamav-unofficial-sigs = with types; {

Ah, ok this is a completely different project that just adds on to `clamav` - definitely a valid reason to keep the module separate.

Looking at [this](https://github.com/extremeshok/clamav-unofficial-sigs/blob/master/config/master.conf#L43) comment points out why you will need values from the `clamav` configuration... After [this](https://github.com/NixOS/nixpkgs/pull/106698) PR is merged you will be able to access the values you need, in this case via `config.services.clamav.daemon.settinsg.PidFile`.
