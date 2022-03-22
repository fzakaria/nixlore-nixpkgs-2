From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: unbreak mixed Pulse/Pipewire setups
Date: Tue, 22 Mar 2022 08:37:54 +0000
Message-ID: <165231.rc831898053@nixpkgs.nixlore.dev>
In-Reply-To: <165231.rc831896926@nixpkgs.nixlore.dev>
References: <165231@nixpkgs.nixlore.dev> <165231.rc831896926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165231#discussion_r831898053
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -33,6 +35,12 @@ in
>      ];
>  
>      environment.systemPackages = [ cfg.package ];
> +
> +    environment.etc.wireplumber."main.lua.d"."80-nixos.lua".text = if !pwUsedForAudio then ''
> +      # Pipewire is not used for audio, so prevent it from grabbing audio devices
> +      alsa_monitor.enable = function() end

As far as I can see, it's not really, but what it's doing is basically just stubbing out this function call: https://gitlab.freedesktop.org/pipewire/wireplumber/-/blob/master/src/config/main.lua.d/30-alsa-monitor.lua
