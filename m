From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble,murmur: 1.3.4 -> 1.4.231
Date: Thu, 24 Feb 2022 15:16:04 +0000
Message-ID: <161663.rc813981916@nixpkgs.nixlore.dev>
In-Reply-To: <161663.rc813947403@nixpkgs.nixlore.dev>
References: <161663@nixpkgs.nixlore.dev> <161663.rc813947403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161663#discussion_r813981916
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -1,62 +1,39 @@
> [...]
>  , avahi, boost, libopus, libsndfile, protobuf, speex, libcap
>  , alsa-lib, python3
>  , rnnoise
>  , jackSupport ? false, libjack2
>  , speechdSupport ? false, speechd
>  , pulseSupport ? false, libpulseaudio
> -, iceSupport ? false, zeroc-ice
> +, pipewireSupport ? false, pipewire

Disabled them again since we enable Pipewire and Pulseaudio in all-packages.nix if `stdenv.isLinux` is true.

`meta.platforms` is set to `platforms.linux`, so they would be enabled in any case. I assume this was done for cross-platform support. So do we want to enable them by default?
