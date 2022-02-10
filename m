From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi: add libpulseaudio as optional dependency
Date: Thu, 10 Feb 2022 14:36:44 +0000
Message-ID: <157940.rc803739603@nixpkgs.nixlore.dev>
In-Reply-To: <157940.rc802582893@nixpkgs.nixlore.dev>
References: <157940@nixpkgs.nixlore.dev> <157940.rc802582893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157940#discussion_r803739603
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -12,6 +12,7 @@
>  , proprietaryCodecs ? false, vivaldi-ffmpeg-codecs ? null
>  , enableWidevine ? false, vivaldi-widevine ? null
>  , commandLineArgs ? ""
> +, pulseSupport ? false, libpulseaudio ? null

You're right, I was only referencing `chromium/common.nix`, binding to `config.pulseaudio` certainly makes sense, although personally I don't have that in my config so it didn't occur to me. For `stdenv.linux` i'm a little hesitant to add, especially since this package is currently linux only won't it be equivalent to setting the support to true anyway? I believe there's always the reason of since chromium is doing it so why not? My hesitation mainly stems from the fact that I'm not sure if the audio issue is due to my setup with pipewire or that vivaldi's alsa implementation is simply broken, if it isn't broken for most other ppl then this change would only benefit me and I'm switching everyone else to use pulseaudio from alsa as backend.
