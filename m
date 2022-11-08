From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: adjust cubeb dependencies
Date: Tue, 08 Nov 2022 19:55:01 +0000
Message-ID: <200241.rc1017057144@nixpkgs.nixlore.dev>
In-Reply-To: <200241.rc1017030691@nixpkgs.nixlore.dev>
References: <200241@nixpkgs.nixlore.dev> <200241.rc1017030691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200241#discussion_r1017057144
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

Oh, I misread the intent of the PR. Then I think it's a bit misleading to use the `backendLibs` of the `cubeb` package when the emulator isn't actually using our `cubeb`.

> You tested that the libraries don't indeed work if they are not in LD_LIBRARY_PATH (for DuckStation specifically)?

Yes, they have to be in `LD_LIBRARY_PATH`. My environment has `LD_LIBRARY_PATH` globally (Pipewire's JACK emulation), and when launching with `LD_LIBRARY_PATH= ./result/bin/duckstation-qt` Duckstation fails to initialize audio.
