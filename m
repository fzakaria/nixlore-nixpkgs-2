From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire, unable to set up filter chain via configuration.nix
Date: Sun, 28 Jul 2024 20:59:37 +0000
Message-ID: <193176.c2254642243@nixpkgs.nixlore.dev>
In-Reply-To: <193176@nixpkgs.nixlore.dev>
References: <193176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193176#issuecomment-2254642243
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nowadays you have to put it in `services.pipewire.extraConfig.pipewire`:
```nix
{ config, pkgs, ... }:
let
  pw_voice_dsp_config = {
    // <snip, this looks the same as before>
  };
in
{
  hardware.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    # compatibility layers
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
    // if your filters depend on LV2 plugins you can list their nix packages here if you don't want to fiddle with global `*_PLUGIN_PATH` env variables. not sure if it works for other plugin formats though
    extraLv2Packages = with pkgs; [ lsp-plugins ];

    // Custom config files need to be listed here now:
    extraConfig.pipewire = {
      "99-voice-dsp-source" = pw_voice_dsp_config;
    };
  };
}
```
I've switched away from rnnoise/deepfilternet to a simple gate/compressor/eq setup, but the overall idea is similar.
