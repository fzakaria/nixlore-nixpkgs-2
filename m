From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.18.4 -> 0.19.1
Date: Sat, 08 Apr 2023 01:03:28 +0000
Message-ID: <224152.rc1161039309@nixpkgs.nixlore.dev>
In-Reply-To: <224152.rc1161038933@nixpkgs.nixlore.dev>
References: <224152@nixpkgs.nixlore.dev> <224152.rc1161038933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224152#discussion_r1161039309
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -121,21 +124,20 @@ stdenv.mkDerivation rec {
> [...]
> -    "-Wno-format-security"
> -  ];
> -
>    cmakeFlags = [
>      "-Wno-dev"
>    ];
>  
> +  NIX_LDFLAGS = "-lX11";

Actually yeah if I add a line to the patch right after the ffmpeg one that does `list(APPEND PLATFORM_LIBRARIES ${X11_LIBRARIES})` it fixes it

That's an upstream problem since I see they are including `${X11_INCLUDE_DIRS}` when X11 is found but not actually adding the libraries like it does for other deps (and I suppose it worked by accident because of their precompiled ffmpeg binaries)
