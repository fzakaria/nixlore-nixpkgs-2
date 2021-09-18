From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenmpt: default to supporting pulseaudio
Date: Sat, 18 Sep 2021 09:43:32 +0000
Message-ID: <138345.rc711566483@nixpkgs.nixlore.dev>
In-Reply-To: <138345.rc711565007@nixpkgs.nixlore.dev>
References: <138345@nixpkgs.nixlore.dev> <138345.rc711565007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138345#discussion_r711566483
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26475,7 +26475,9 @@ with pkgs;
>  
>    vivaldi-widevine = callPackage ../applications/networking/browsers/vivaldi/widevine.nix { };
>  
> -  libopenmpt = callPackage ../applications/audio/libopenmpt { };
> +  libopenmpt = callPackage ../applications/audio/libopenmpt {
> +    usePulseAudio = config.pulseaudio or stdenv.isLinux;

hm, I guess `stdenv` is available in there.

1. that's what (some) other packages like `libao` 
2. I thought it was related to deps like this that might only be enabled on certain platforms, and thus that determination might be made at the all-packages level?

I'm not sure, I can change the patch to just be `s/false/stdenv.isLinux`.
