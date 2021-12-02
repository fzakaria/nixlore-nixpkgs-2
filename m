From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shairport-sync: add firewall rules
Date: Thu, 02 Dec 2021 11:44:04 +0000
Message-ID: <148049.rc761014474@nixpkgs.nixlore.dev>
In-Reply-To: <148049.rc759657716@nixpkgs.nixlore.dev>
References: <148049@nixpkgs.nixlore.dev> <148049.rc759657716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148049#discussion_r761014474
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
> @@ -66,6 +74,9 @@ in
>          extraGroups = [ "audio" ] ++ optional config.hardware.pulseaudio.enable "pulse";
>        };
>  
> +    networking.firewall.allowedTCPPorts = if cfg.openFirewall then [ 5000 ] else [];

Great idea!  I've changed this to use `mkIf`.
