From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: add support for srt protocol
Date: Sat, 13 Mar 2021 15:52:58 +0000
Message-ID: <116173.rc593767257@nixpkgs.nixlore.dev>
In-Reply-To: <116173.patch.0cef0e910e29@nixpkgs.nixlore.dev>
References: <116173@nixpkgs.nixlore.dev> <116173.patch.0cef0e910e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116173#discussion_r593767257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24395,7 +24395,9 @@ in
>  
>    oberon-risc-emu = callPackage ../misc/emulators/oberon-risc-emu { };
>  
> -  obs-studio = libsForQt5.callPackage ../applications/video/obs-studio { };
> +  obs-studio = libsForQt5.callPackage ../applications/video/obs-studio {
> +    ffmpeg = ffmpeg-full.override { srt = srt; };

Did we already check if inherit srt works here?
