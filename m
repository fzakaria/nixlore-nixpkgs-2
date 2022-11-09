From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: adjust cubeb dependencies
Date: Wed, 09 Nov 2022 01:51:58 +0000
Message-ID: <200241.rc1017320945@nixpkgs.nixlore.dev>
In-Reply-To: <200241.patch.a12628e25ef0@nixpkgs.nixlore.dev>
References: <200241@nixpkgs.nixlore.dev> <200241.patch.a12628e25ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200241#discussion_r1017320945
X-GitHub-Login: vs49688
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

rpcs3 supports pulseaudio/alsa independently of cubeb (and tries to link with it). Unless the dependency is propagated (and even then I'm a bit iffy 'cause it's less clear), cubeb should be added alongside, not replacing.
