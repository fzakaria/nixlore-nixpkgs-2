From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pipewire 0.3.31
Date: Tue, 29 Jun 2021 17:02:30 +0000
Message-ID: <128540.rc660805435@nixpkgs.nixlore.dev>
In-Reply-To: <128540.rc660533530@nixpkgs.nixlore.dev>
References: <128540@nixpkgs.nixlore.dev> <128540.rc660533530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128540#discussion_r660805435
X-GitHub-Login: arcnmx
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

I feel like having some of these just be typed module options with defaults would work better? Then mkDefault, mkForce, etc would just work as expected to append/replace entries.
