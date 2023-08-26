From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: fix image data mime type detection
Date: Sat, 26 Aug 2023 00:50:38 +0000
Message-ID: <251474.rc1306270925@nixpkgs.nixlore.dev>
In-Reply-To: <251474.patch.61ead5b89000@nixpkgs.nixlore.dev>
References: <251474@nixpkgs.nixlore.dev> <251474.patch.61ead5b89000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251474#discussion_r1306270925
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-clipboard/default.nix b/pkgs/tools/wayland/wl-clipboard/default.nix
> @@ -22,7 +23,7 @@ stdenv.mkDerivation rec {
>  
>    strictDeps = true;
>    nativeBuildInputs = [ meson ninja pkg-config wayland-scanner ];
> -  buildInputs = [ wayland wayland-protocols ];
> +  buildInputs = [ wayland wayland-protocols xdg-utils ];

This will not fix the issue since it is being used at run time and not search at build time: https://github.com/bugaevc/wl-clipboard/blob/6256adf6d936ec182e1daf6b7fd833a709a1ac5b/src/util/files.c#L173

You would either need to use `makeWrapper` to prepend to `PATH` or patch the linked file to refer to the full path to `xdg-mime`.
