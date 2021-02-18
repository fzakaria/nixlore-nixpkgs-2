From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Thu, 18 Feb 2021 22:54:24 +0000
Message-ID: <110615.c781688747@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-781688747
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what it supposed to look like, that's what I've got:
```conf
exec = {/nix/store/kq5ywwjjg7xyjplprirx5m5ijf1vav58-pipewire-0.3.21-mediaSession/bin/pipewire-media-session = {args = ""}}
modules = {libpipewire-module-protocol-native = null libpipewire-module-access = {args = {access = {allowed = [/nix/store/kq5ywwjjg7xyjplprirx5m5ijf1vav58-pipewire-0.3.21-mediaSession/bin/pipewire-media-session] force = flatpak rejected = [] restricted = []}}} libpipewire-module-adapter = null libpipewire-module-client-device = null libpipewire-module-client-node = null libpipewire-module-link-factory = null libpipewire-module-metadata = null libpipewire-module-portal = null libpipewire-module-profiler = null libpipewire-module-rtkit = {args = {} flags = ifexists|nofail} libpipewire-module-session-manager = null libpipewire-module-spa-device-factory = null libpipewire-module-spa-node-factory = null}
objects = {}
properties = {link.max-buffers = 16}
spa-libs = {api.alsa.* = alsa/libspa-alsa api.bluez5.* = bluez5/libspa-bluez5 api.jack.* = jack/libspa-jack api.libcamera.* = libcamera/libspa-libcamera api.v4l2.* = v4l2/libspa-v4l2 api.vulkan.* = vulkan/libspa-vulkan audio.convert* = audioconvert/libspa-audioconvert support.* = support/libspa-support}
```
edit: using triplebackquotes for pipewire.conf so linebreaks are not lost

and that's how I configured it:
``` nix
{ config, pkgs, ... }: {
  security.rtkit.enable = true;
  nixpkgs.config.pulseaudio = true;
  hardware.pulseaudio.enable = pkgs.lib.mkForce false;
  services.pipewire = {
    enable = true;
    package = pkgs.master.pipewire;
    alsa.enable = true;
    pulse.enable = true;
    jack.enable = true;
  };
}

```
