From: "SlothOfAnarchy" <SlothOfAnarchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/clamav-unofficial-sigs: init at 7.2
Date: Tue, 15 Dec 2020 12:29:45 +0000
Message-ID: <106453.rc543301504@nixpkgs.nixlore.dev>
In-Reply-To: <106453.rc540542713@nixpkgs.nixlore.dev>
References: <106453@nixpkgs.nixlore.dev> <106453.rc540542713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106453#discussion_r543301504
X-GitHub-Login: SlothOfAnarchy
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

The option could also be moved there, I just thought I'd create a separate module and option because the signatures are not from any official source.

This service can be seen as extension to freshclam. It uses other malware signature sites (possibly paid ones with credentials) and adds the signatures to the clamav database.
