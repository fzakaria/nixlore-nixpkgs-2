From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: adjust cubeb dependencies
Date: Wed, 09 Nov 2022 09:11:20 +0000
Message-ID: <200241.rc1017660865@nixpkgs.nixlore.dev>
In-Reply-To: <200241.rc1017320945@nixpkgs.nixlore.dev>
References: <200241@nixpkgs.nixlore.dev> <200241.rc1017320945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200241#discussion_r1017660865
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/rpcs3/default.nix b/pkgs/applications/emulators/rpcs3/default.nix
> @@ -66,8 +65,7 @@ gcc11Stdenv.mkDerivation {
>      qtbase qtquickcontrols qtmultimedia openal glew vulkan-headers vulkan-loader libpng ffmpeg
>      libevdev zlib libusb1 curl wolfssl python3 pugixml faudio flatbuffers
>    ] ++ lib.optional sdl2Support SDL2
> -    ++ lib.optional pulseaudioSupport libpulseaudio
> -    ++ lib.optional alsaSupport alsa-lib
> +    ++ lib.optionals cubebSupport cubeb.passthru.backendLibs

ALSA and Pulse aren't used independently anymore.
https://github.com/RPCS3/rpcs3/commit/37a722cc1deac48658ced76d251aedcd9a9dac03
