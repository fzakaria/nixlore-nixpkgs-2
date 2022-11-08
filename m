From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: adjust cubeb dependencies
Date: Tue, 08 Nov 2022 19:41:49 +0000
Message-ID: <200241.rc1017045460@nixpkgs.nixlore.dev>
In-Reply-To: <200241.rc1017030691@nixpkgs.nixlore.dev>
References: <200241@nixpkgs.nixlore.dev> <200241.rc1017030691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200241#discussion_r1017045460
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

I just tried, and it's still using the vendored version of cubeb which is built statically so you need the backends in `buildInputs` for headers and in `LD_LIBRARY_PATH` to lazy load (still, no connection to our `cubeb` package whatsoever). We will need to see if it's easy to coax it to use our cubeb.
