From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: consider: mpv should use ffmpeg-full to include things like v4l2 support, etc
Date: Thu, 20 Jul 2023 20:29:26 +0000
Message-ID: <244565.c1644560360@nixpkgs.nixlore.dev>
In-Reply-To: <244565@nixpkgs.nixlore.dev>
References: <244565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244565#issuecomment-1644560360
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pkgs/applications/video/mpv/default.nix --- 1/2 --- Nix
83 83     AVFoundation CoreFoundation CoreMedia Cocoa CoreAudio MediaPlayer Accelerate;
84 84   luaEnv = lua.withPackages (ps: with ps; [ luasocket ]);
.. 85 
.. 86   ffmpeg_5_full = ffmpeg_5.override { ffmpegVariant = "full"; };
85 87 in stdenv.mkDerivation (finalAttrs: {
86 88   pname = "mpv";
87 89   version = "0.35.1";

pkgs/applications/video/mpv/default.nix --- 2/2 --- Nix
145   ++ lib.optionals waylandSupport [ wayla 147   ++ lib.optionals waylandSupport [ wayla
... nd-scanner ];                             ... nd-scanner ];
146                                           148 
147   buildInputs = [                         149   buildInputs = [
148     ffmpeg_5                              150     ffmpeg_5_full
149     freetype                              151     freetype
150     libass                                152     libass
151     libpthreadstubs                       153     libpthreadstubs

```

This fixes v4l2 in mpv. Note the my original post's example is misleading, v4l2 devices are too special to be used the way I was attempting.
