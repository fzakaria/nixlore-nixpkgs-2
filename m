From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mate: reformat nix expressions and use git repository to list versions for the update script
Date: Tue, 19 Jul 2022 11:27:46 +0000
Message-ID: <181225.rc924381141@nixpkgs.nixlore.dev>
In-Reply-To: <181225.rc924340409@nixpkgs.nixlore.dev>
References: <181225@nixpkgs.nixlore.dev> <181225.rc924340409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181225#discussion_r924381141
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/libmatemixer/default.nix b/pkgs/desktops/mate/libmatemixer/default.nix
> @@ -1,6 +1,14 @@
> [...]
> +, stdenv
> +, fetchurl
> +, pkg-config
> +, gettext
> +, glib
> +, alsaSupport ? stdenv.isLinux
> +, alsa-lib
> +, pulseaudioSupport ? config.pulseaudio or true

Why?

It seems that there is not a consensus on nixpkgs:
``` console
$ grep -r -i 'pulseaudiosupport ?'
pkgs/os-specific/linux/guvcview/default.nix:, pulseaudioSupport ? config.pulseaudio or stdenv.isLinux
pkgs/desktops/mate/mate-settings-daemon/default.nix:, pulseaudioSupport ? stdenv.config.pulseaudio or true
pkgs/desktops/mate/libmatemixer/default.nix:, pulseaudioSupport ? config.pulseaudio or true
pkgs/development/libraries/pcaudiolib/default.nix:, pulseaudioSupport ? config.pulseaudio or stdenv.isLinux
pkgs/development/libraries/ffmpeg/generic.nix:, pulseaudioSupport ? stdenv.isLinux
pkgs/development/libraries/SDL/default.nix:, pulseaudioSupport ? config.pulseaudio or stdenv.isLinux && !stdenv.hostPlatform.isAndroid, libpulseaudio
pkgs/development/libraries/audio/rtaudio/default.nix:, pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux
pkgs/development/libraries/audio/roc-toolkit/default.nix:  pulseaudioSupport ? true,
pkgs/development/libraries/SDL2/default.nix:, pulseaudioSupport ? config.pulseaudio or stdenv.isLinux && !stdenv.hostPlatform.isAndroid
pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix:, pulseaudioSupport ? mediaSupport
pkgs/applications/networking/browsers/firefox/common.nix:, pulseaudioSupport ? stdenv.isLinux, libpulseaudio
pkgs/applications/networking/instant-messengers/zoom-us/default.nix:, pulseaudioSupport ? true
pkgs/applications/radio/gqrx/default.nix:, pulseaudioSupport ? true, libpulseaudio
pkgs/applications/emulators/wine/default.nix:  pulseaudioSupport ? false,
pkgs/applications/emulators/rpcs3/default.nix:, pulseaudioSupport ? true, libpulseaudio
pkgs/applications/video/obs-studio/default.nix:, pulseaudioSupport ? config.pulseaudio or stdenv.isLinux
pkgs/applications/video/aegisub/default.nix:, pulseaudioSupport ? config.pulseaudio or stdenv.isLinux
pkgs/applications/audio/cmus/default.nix:, pulseaudioSupport ? config.pulseaudio or false, libpulseaudio ? null
pkgs/applications/audio/reaper/default.nix:, pulseaudioSupport ? config.pulseaudio or true
pkgs/applications/audio/snapcast/default.nix:, pulseaudioSupport ? false, libpulseaudio
pkgs/applications/audio/audio-recorder/default.nix:, pulseaudioSupport ? true, libpulseaudio }:
pkgs/applications/audio/mimic/default.nix:, pulseaudioSupport ? config.pulseaudio or false, libpulseaudio }:
pkgs/tools/video/replay-sorcery/default.nix:, pulseaudioSupport ? true, libpulseaudio
```
