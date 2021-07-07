From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pipewire 0.3.31
Date: Wed, 07 Jul 2021 23:29:59 +0000
Message-ID: <128540.rc665769382@nixpkgs.nixlore.dev>
In-Reply-To: <128540.rc660533530@nixpkgs.nixlore.dev>
References: <128540@nixpkgs.nixlore.dev> <128540.rc660533530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128540#discussion_r665769382
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix b/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix
> @@ -15,13 +15,15 @@ let
> [...]
>      media-session = (builtins.fromJSON (builtins.readFile ./media-session.conf.json));
>      v4l2-monitor = (builtins.fromJSON (builtins.readFile ./v4l2-monitor.conf.json));
>    };
>  
>    configs = {
>      alsa-monitor = recursiveUpdate defaults.alsa-monitor cfg.config.alsa-monitor;
>      bluez-monitor = recursiveUpdate defaults.bluez-monitor cfg.config.bluez-monitor;
> +    bluez-hardware = recursiveUpdate defaults.bluez-hardware cfg.config.bluez-hardware;

My experience has been that `environment.systemPackages` works this way, but  `services.pipewire.media-session.config.bluez-monitor.rules` does not. 

So, if you want to add a rule, keeping the defaults instead of replacing them, you have to look up the defaults and explicitly add them to your config (and keep them updated). (And yeah, that's probably not desired.)
