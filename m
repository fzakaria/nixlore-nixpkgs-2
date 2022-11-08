From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: adjust cubeb dependencies
Date: Tue, 08 Nov 2022 19:28:01 +0000
Message-ID: <200241.rc1017033947@nixpkgs.nixlore.dev>
In-Reply-To: <200241.rc1017030691@nixpkgs.nixlore.dev>
References: <200241@nixpkgs.nixlore.dev> <200241.rc1017030691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200241#discussion_r1017033947
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
> @@ -45,13 +45,12 @@ stdenv.mkDerivation rec {
> [...]
>      libevdev
> -    libpulseaudio
>      libXrandr
>      mesa
>      qtbase
>      vulkan-loader
>      #wayland
> -  ];

Having the libraries in just `LD_LIBRARY_PATH` (but not in `buildInputs`) doesn't work, does that mean they have to be in both places?

> If you have Pipewire with JACK emulation enabled in your NixOS config

I do. EDIT: Wait, I'm wrong, I have Pipewire with Pulse and ALSA emulation, not JACK.
