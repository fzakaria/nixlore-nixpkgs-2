From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: adjust cubeb dependencies
Date: Tue, 08 Nov 2022 22:22:23 +0000
Message-ID: <200241.rc1017175590@nixpkgs.nixlore.dev>
In-Reply-To: <200241.rc1017030691@nixpkgs.nixlore.dev>
References: <200241@nixpkgs.nixlore.dev> <200241.rc1017030691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200241#discussion_r1017175590
X-GitHub-Login: thiagokokada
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

If I understand correctly, I concur with @zhaofengli. We shouldn't inject the `cubeb` package for derivations that don't link on it (because e.g.: they use their own embedded copy). I still think the refactors of `cubeb` derivation makes sense though.
