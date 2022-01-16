From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Sun, 16 Jan 2022 22:42:49 +0000
Message-ID: <152936.rc785526685@nixpkgs.nixlore.dev>
In-Reply-To: <152936.patch.96ade2d878f2@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.patch.96ade2d878f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r785526685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
> @@ -0,0 +1,73 @@
> [...]
> +, catch2, cmake, ninja, pkg-config, wrapQtAppsHook
> +, boost173, ffmpeg, libusb1, qtbase, qtdeclarative, qtmultimedia, qttools, rapidjson, SDL2
> +, alsaSupport      ? stdenv.isLinux,                      alsa-lib
> +, discordSupport   ? true
> +, fdkSupport       ? true,                                fdk_aac
> +, jackaudioSupport ? true,                                libjack2
> +, onlineSupport    ? true
> +, pulseSupport     ? config.pulseaudio or stdenv.isLinux, libpulseaudio

```suggestion
, pulseSupport     ? stdenv.isLinux, libpulseaudio
```
this causes unnecessary rebuilds when using pipewire
