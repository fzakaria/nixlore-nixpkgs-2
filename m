From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: support alsa
Date: Thu, 12 Nov 2020 07:02:24 +0000
Message-ID: <103485.rc521878092@nixpkgs.nixlore.dev>
In-Reply-To: <103485.rc521877042@nixpkgs.nixlore.dev>
References: <103485@nixpkgs.nixlore.dev> <103485.rc521877042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103485#discussion_r521878092
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -8,6 +8,7 @@
>  # Runtime
>  , coreutils, faac, pciutils, procps, utillinux
>  , pulseaudioSupport ? true, libpulseaudio ? null
> +, alsaSupport ? stdenv.isLinux, alsaLib ? null

@doronbehar That's not true. We have no `hardware.pulseaudio.enable = true;` by default. Also a lot of packages support bare ALSA setups by default, so zoom-us should too. Also makes no harm, since zoom sees both. Will use pulseaudio by default but fallback to alsa if pulseaudio is not running
