From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: unbreak mixed Pulse/Pipewire setups
Date: Fri, 25 Mar 2022 23:01:55 +0000
Message-ID: <165231.rc835658996@nixpkgs.nixlore.dev>
In-Reply-To: <165231.patch.435a5b675be2@nixpkgs.nixlore.dev>
References: <165231@nixpkgs.nixlore.dev> <165231.patch.435a5b675be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165231#discussion_r835658996
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -33,6 +35,12 @@ in
>      ];
>  
>      environment.systemPackages = [ cfg.package ];
> +
> +    environment.etc."wireplumber/main.lua.d/80-nixos.lua".text = lib.mkIf (!pwUsedForAudio) ''
> +      # Pipewire is not used for audio, so prevent it from grabbing audio devices
> +      alsa_monitor.enable = function() end
> +    '';

```suggestion
    environment.etc."wireplumber/main.lua.d/80-nixos.lua" = lib.mkIf (!pwUsedForAudio) { text = ''
      # Pipewire is not used for audio, so prevent it from grabbing audio devices
      alsa_monitor.enable = function() end
    ''; };
```
