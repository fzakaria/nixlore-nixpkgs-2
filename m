From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 28 Oct 2021 11:42:34 +0000
Message-ID: <102547.c953765041@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-953765041
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

21.05 is a bit on the old side. On nixos-unstable that and the other filter-chain examples are installed in the config data directory, so you can run them with e.g. `pipewire -c filter-chain/source-rnnoise.conf`assuming you have all their dependencies set up. In the case of the virtual surround configs you'll need to have the HRIR files in one of the config directories for pipewire (basically `/etc/pipewire` or `~/.config/pipewire`). If you put the datafiles somewhere else you'll obviously have to update the config to reflect that.

If you want to customize the config you'll need to copy the file to `~/.config/pipewire` for user-specific changes or, especially if you set up a systemd service, generate it into `/etc/pipewire` from your configuration.nix by adding an attrset with the contents you want and writing it to `/etc` like the [pipewire module](https://github.com/NixOS/nixpkgs/blob/2ddc335e6f32b875e14ad9610101325b306a0add/nixos/modules/services/desktops/pipewire/pipewire.nix#L188) does.

The full thing would look something like this:
```nix
{ config, pkgs, ... }:
let
  json = pkgs.formats.json {};
  pw_rnnoise_config = {
    "context.properties" = { "log.level" = 0; };
    "context.spa-libs" = {
      "audio.convert.*" = "audioconvert/libspa-audioconvert";
      "support.*" = "support/libspa-support";
    };
    "context.modules" = [
      {
        name = "libpipewire-module-rtkit";
        args = {
          #"nice.level"   = -11;
          #"rt.prio"      = 88;
          #"rt.time.soft" = 2000000;
          #"rt.time.hard" = 2000000;
        };
        flags = [ "ifexists" "nofail" ];
      }
      { name = "libpipewire-module-protocol-native"; }
      { name = "libpipewire-module-client-node"; }
      { name = "libpipewire-module-adapter"; }

      {
        name = "libpipewire-module-filter-chain";
        args = {
          "node.name"        = "effect_input.rnnoise";
          "node.description" = "Noise Canceling source";
          "media.name"       = "Noise Canceling source";
          "filter.graph" = {
            nodes = [
              {
                type   = "ladspa";
                name   = "rnnoise";
                plugin = "librnnoise_ladspa";
                label  = "noise_suppressor_mono";
                control = {
                  "VAD Threshold (%)" = 50.0;
                 };
              }
            ];
          };
          "capture.props" = {
            "node.passive" = true;
            "node.target" = "alsa_input.usb-M-Audio_Fast_Track-00.pro-input-0"
            "audio.position" = [ "AUX0" ];
          };
          "playback.props" = {
            "audio.position" = [ "MONO" ];
            "media.class" = "Audio/Source";
          };
        };
      }
    ];
  };
in
{
  environment.etc."pipewire/source-rnnoise.conf" = {
      source = json.generate "source-rnnoise.conf" pw_rnnoise_config;
  };
  systemd.user.services."pipewire-source-rnnoise" = {
    environment = { LADSPA_PATH = "${pkgs.rnnoise-plugin}/lib/ladspa"; };
    description = "Noise canceling source for pipewire";
    requires = ["pipewire.service"];
    script = "${pkgs.pipewire}/bin/pipewire -c source-rnnoise.conf";
    enable = true;
    path = with pkgs; [pipewire rnnoise-plugin];
  };
}
```

Example is using the RNNoise sample since that has a shorter config than the other samples. ~~I haven't tested this nixos config so it might not work as-is but~~ it should convey the basic idea well enough. It might also be possible to simply add the filter-chain module in `services.pipewire.config.pipewire` but that is also something I haven't got around to trying yet.

EDIT: updated example, this should work as-is just by saving it to a file and adding that to the imports list at the start of your configuration.nix
