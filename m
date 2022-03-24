From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: unbreak mixed Pulse/Pipewire setups
Date: Thu, 24 Mar 2022 17:29:48 +0000
Message-ID: <165231.rc834559708@nixpkgs.nixlore.dev>
In-Reply-To: <165231.patch.435a5b675be2@nixpkgs.nixlore.dev>
References: <165231@nixpkgs.nixlore.dev> <165231.patch.435a5b675be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165231#discussion_r834559708
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -152,13 +162,18 @@ in {
> [...]
>          assertion = cfg.jack.enable -> !config.services.jack.jackd.enable;
>          message = "PipeWire based JACK emulation doesn't use the JACK service. This option requires `services.jack.jackd.enable` to be set to false";
>        }
> +      {
> +        # JACK intentionally not checked, as PW-on-JACK setups are a thing that some people may want
> +        assertion = (cfg.alsa.enable || cfg.pulse.enable) -> cfg.audio.enable;
> +        message = "Using PipeWire's ALSA/PulseAudio compatibility layers requires running PipeWire as the sound server. Set `services.pipewire.audio.enable` to true.";
> +      }

Not sure about this assertion. We generally allow people to mess with the configuration even if they are not enabling the module.

This allow for someone to have all the configuration for `pipewire` set in some file, but control the enablement in another place (for example, in a `hosts/<my-host>.nix` file).
