From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Mon, 06 Dec 2021 22:36:09 +0000
Message-ID: <148479.rc763460320@nixpkgs.nixlore.dev>
In-Reply-To: <148479.patch.3a768c3e7f00@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev> <148479.patch.3a768c3e7f00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#discussion_r763460320
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
> @@ -56,34 +75,40 @@ with lib; stdenv.mkDerivation rec {
> [...]
>    '';
> 
>    enableParallelBuilding = true;
> 
> -  nativeBuildInputs = [ makeWrapper pkg-config ];
> -  buildInputs = [ alsa-lib curl glew glfw gtk2-x11 jansson libjack2 libsamplerate libzip rtaudio rtmidi speex ];
> +  nativeBuildInputs = [ makeWrapper pkg-config wrapGAppsHook ];
> +  buildInputs = [ alsa-lib curl ghc_filesystem glew glfw gtk3-x11 jansson jq libarchive libjack2 libpulseaudio libsamplerate rtaudio rtmidi speex zstd ];

Should `jq` be in `nativeBuildInputs`?
