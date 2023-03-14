From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.63 -> 0.3.63
Date: Tue, 14 Mar 2023 20:24:13 +0000
Message-ID: <207895.c1468786778@nixpkgs.nixlore.dev>
In-Reply-To: <207895@nixpkgs.nixlore.dev>
References: <207895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207895#issuecomment-1468786778
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My time to shine! This is how my pipewire config looks (take out the things you don't want), but this just removes the bell, as it was driving me insane as well...
```nix
{ config, lib, ... }:

let
  defaultConfig = lib.importJSON (<nixpkgs/nixos/modules/services/desktops/pipewire/daemon/pipewire.conf.json>);

  finalConfig = let
    filteredModules = builtins.filter (v: v.name != "libpipewire-module-x11-bell") defaultConfig."context.modules";
  in defaultConfig // { "context.modules" = filteredModules; };
in {
  # disable sound as it might cause issues
  sound.enable = lib.mkForce false;

  # required to disable pulseaudio 
  hardware.pulseaudio.enable = lib.mkForce false;

  # rtkit is optional but recommended
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;

    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;

    config.pipewire = finalConfig;
  };
}
```
