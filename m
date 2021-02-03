From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signumone-ks: init at 3.1.2
Date: Wed, 03 Feb 2021 10:35:45 +0000
Message-ID: <108191.rc569304567@nixpkgs.nixlore.dev>
In-Reply-To: <108191.rc568437225@nixpkgs.nixlore.dev>
References: <108191@nixpkgs.nixlore.dev> <108191.rc568437225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108191#discussion_r569304567
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/signumone-ks/default.nix b/pkgs/applications/misc/signumone-ks/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    autoPatchelfHook
> +    dpkg
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    atk glibc gdk-pixbuf stdenv.cc.cc ffmpeg
> +    libav_0_8 gtk3 libXtst

Actually, you should be fine with ffmpeg_3:
```
$ nix-build -A ffmpeg_3
$ ls result/lib
libavcodec.so             libavfilter.so.6          libavresample.so.3.7.0   libswresample.so
libavcodec.so.57          libavfilter.so.6.107.100  libavutil.so             libswresample.so.2
libavcodec.so.57.107.100  libavformat.so            libavutil.so.55          libswresample.so.2.9.100
libavdevice.so            libavformat.so.57         libavutil.so.55.78.100   libswscale.so
libavdevice.so.57         libavformat.so.57.83.100  libpostproc.so           libswscale.so.4
libavdevice.so.57.10.100  libavresample.so          libpostproc.so.54        libswscale.so.4.8.100
libavfilter.so            libavresample.so.3        libpostproc.so.54.7.100
```
