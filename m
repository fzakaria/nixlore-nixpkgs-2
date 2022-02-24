From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble,murmur: 1.3.4 -> 1.4.231
Date: Thu, 24 Feb 2022 19:34:53 +0000
Message-ID: <161663.rc814204492@nixpkgs.nixlore.dev>
In-Reply-To: <161663.rc813947403@nixpkgs.nixlore.dev>
References: <161663@nixpkgs.nixlore.dev> <161663.rc813947403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161663#discussion_r814204492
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

Looking at the git log, `platforms.linux` is used since at least 2015 and it seems since then nobody cared about cross-platform support. So I set these options to true and removed the settings from all-packages.nix.
