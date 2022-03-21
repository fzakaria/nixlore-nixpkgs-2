From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] pulseaudio: 14.2 -> 15.0, switch to meson, enable tests
Date: Mon, 21 Mar 2022 01:15:15 +0000
Message-ID: <160097.rc830705423@nixpkgs.nixlore.dev>
In-Reply-To: <160097.patch.86b38e1ea4c4@nixpkgs.nixlore.dev>
References: <160097@nixpkgs.nixlore.dev> <160097.patch.86b38e1ea4c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160097#discussion_r830705423
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -1,9 +1,13 @@
> [...]
>  , xorg, libcap, alsa-lib, glib, dconf
>  , avahi, libjack2, libasyncns, lirc, dbus
>  , sbc, bluez5, udev, openssl, fftwFloat
>  , soxr, speexdsp, systemd, webrtc-audio-processing
> +, check
> +, meson
> +, ninja
> +, m4

All these new inputs are semantically related build tools, I suggest grouping them on a single line.
Alternative: Run `nixpgs-fmt` on it as a 2nd separate commit once everything works, this enforces a *one input per line* style.
