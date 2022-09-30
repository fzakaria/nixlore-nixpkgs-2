From: "mabequinho" <mabequinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire, unable to set up filter chain via configuration.nix
Date: Fri, 30 Sep 2022 10:40:00 +0000
Message-ID: <193176.c1263410052@nixpkgs.nixlore.dev>
In-Reply-To: <193176@nixpkgs.nixlore.dev>
References: <193176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193176#issuecomment-1263410052
X-GitHub-Login: mabequinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You know if something like this would be enough? Since pipewire now can use split conf files I think it could work if there´s a way to generate the `/etc/pipewire/pipewire.conf.d/99-input-denoising.conf` without the leading and trailing brackets.

I´m trying to make something like this https://github.com/werman/noise-suppression-for-voice

```{ config, pkgs, ... }:
let
  json = pkgs.formats.json {};
  pw_rnnoise_config = {

  "context.modules"= [

###MICFILTER
    { "name" = "libpipewire-module-filter-chain";
        "args" = {
            "node.description" = "Noise Canceling source";
            "media.name"       = "Noise Canceling source";
            "filter.graph" = {
                "nodes" = [
                    {
                        "type"   = "ladspa";
                        "name"   = "rnnoise";
                        "plugin" = "${pkgs.rnnoise-plugin}/lib/ladspa/librnnoise_ladspa.so";
                        "label"  = "noise_suppressor_stereo";
                        "control" = {
                            "VAD Threshold (%)" = 50.0;
                        };
                    }
                ];
            };
            "audio.position" = [ "FL" "FR" ];
            "capture.props" = {
                "node.name" = "effect_input.rnnoise";
                "node.passive" = true;
            };
            "playback.props" = {
                "node.name" = "effect_output.rnnoise";
                "media.class" = "Audio/Source";
            };
        };
    }
];

  };
in
{
  environment.etc."pipewire/pipewire.conf.d/99-input-denoising.conf" = {
      source = json.generate "99-input-denoising.conf" pw_rnnoise_config;
  };
}

```
