From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: unbreak mixed Pulse/Pipewire setups
Date: Tue, 22 Mar 2022 10:06:24 +0000
Message-ID: <165231.c1074976317@nixpkgs.nixlore.dev>
In-Reply-To: <165231@nixpkgs.nixlore.dev>
References: <165231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165231#issuecomment-1074976317
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: The option `environment.etc.wireplumber.main.lua.d' does not exist. Definition values:
       - In `/nix/store/23l14i0pmn3gwabzxhslc46x1jikw3kh-source/nixos/modules/services/desktops/pipewire/wireplumber.nix':
           {
             "80-nixos.lua" = {
               text = ''
                 # Pipewire is not used for audio, so prevent it from grabbing audio devices
                 alsa_monitor.enable = function() end
           ...
(use '--show-trace' to show detailed location information)
```
My config:
```
  disabledModules = [
    "services/desktops/pipewire/pipewire.nix"
    "services/desktops/pipewire/wireplumber.nix"
  ];

  imports = [
    "${the-unplumbening}/nixos/modules/services/desktops/pipewire/pipewire.nix"
    "${the-unplumbening}/nixos/modules/services/desktops/pipewire/wireplumber.nix"
  ];


  # Enable sound.
  sound.enable = true;
  hardware.pulseaudio.enable = true;
  ...
  services.xserver.desktopManager.gnome.enable = true;
```
