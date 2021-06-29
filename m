From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pipewire 0.3.31
Date: Tue, 29 Jun 2021 17:23:34 +0000
Message-ID: <128540.rc660820077@nixpkgs.nixlore.dev>
In-Reply-To: <128540.rc660533530@nixpkgs.nixlore.dev>
References: <128540@nixpkgs.nixlore.dev> <128540.rc660533530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128540#discussion_r660820077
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

well afaik typically a list default is set as `config.whatever = [ defaults or whatever ]` (optionally with mkAfter/mkBefore) and not a default/mkOptionDefault nor mkDefault, so that assigning to the list by default appends/merges. Then mkOverride/mkForce can be used to replace the entire list if wanted.

Same goes for attrsets, and I'd argue the rest of the configs should also work similarly?
