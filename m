From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify, renpy: fix wrong ffmpeg references
Date: Tue, 14 Feb 2023 22:18:52 +0000
Message-ID: <216332.rc1106439068@nixpkgs.nixlore.dev>
In-Reply-To: <216332.patch.a51f9c5c1ca9@nixpkgs.nixlore.dev>
References: <216332@nixpkgs.nixlore.dev> <216332.patch.a51f9c5c1ca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216332#discussion_r1106439068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
> @@ -134,8 +134,8 @@ stdenv.mkDerivation {
>        ln -s ${nspr.out}/lib/libnspr4.so $libdir/libnspr4.so
>        ln -s ${nspr.out}/lib/libplc4.so $libdir/libplc4.so
>  
> -      ln -s ${ffmpeg.out}/lib/libavcodec.so* $libdir
> -      ln -s ${ffmpeg.out}/lib/libavformat.so* $libdir
> +      ln -s ${ffmpeg.lib}/lib/libavcodec.so* $libdir
> +      ln -s ${ffmpeg.lib}/lib/libavformat.so* $libdir

FYI if ``lib.getLib`` would have been used here, this could have been prevented.
