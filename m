From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenmpt: default to supporting pulseaudio
Date: Sat, 18 Sep 2021 09:30:55 +0000
Message-ID: <138345.rc711565007@nixpkgs.nixlore.dev>
In-Reply-To: <138345@nixpkgs.nixlore.dev>
References: <138345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138345#discussion_r711565007
X-GitHub-Login: OPNA2608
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

Why did you move this to all-packages.nix?
