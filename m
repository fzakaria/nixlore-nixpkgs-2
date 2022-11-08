From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: adjust cubeb dependencies
Date: Tue, 08 Nov 2022 19:24:12 +0000
Message-ID: <200241.rc1017030691@nixpkgs.nixlore.dev>
In-Reply-To: <200241.patch.a4f1a02babaa@nixpkgs.nixlore.dev>
References: <200241@nixpkgs.nixlore.dev> <200241.patch.a4f1a02babaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200241#discussion_r1017030691
X-GitHub-Login: zhaofengli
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

Adding the backend libraries to `buildInputs` isn't necessary and does nothing. If you have Pipewire with JACK emulation enabled in your NixOS config, the module injects `$LD_LIBRARY_PATH` globally so things may appear to work but doesn't in other setups.
