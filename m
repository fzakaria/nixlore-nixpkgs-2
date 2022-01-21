From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_5: init at 5.0
Date: Fri, 21 Jan 2022 15:53:38 +0000
Message-ID: <155484.rc789776058@nixpkgs.nixlore.dev>
In-Reply-To: <155484.rc789238198@nixpkgs.nixlore.dev>
References: <155484@nixpkgs.nixlore.dev> <155484.rc789238198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155484#discussion_r789776058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -121,7 +123,7 @@ stdenv.mkDerivation rec {
>        (ifMinVer "0.6" "--enable-avdevice")
>        "--enable-avfilter"
>        (ifMinVer "0.6" "--enable-avformat")
> -      (ifMinVer "1.0" "--enable-avresample")
> +      (ifMinVer "1.0" (ifMaxVer "4.4" "--enable-avresample"))

That didn't work...

```
configure flags: --disable-static --prefix=/nix/store/xzgqkbn1vlyh0vag6czbkhwvvmafhk6f-ffmpeg-5.0 --arch=x86_64 --target_os=linux --enable-gpl --enable-version3 --enable-shared --enable-pic --enable-libsrt --enable-runtime-cpudetect --enable-hardcoded-tables --enable-pthreads --disable-w32threads --disable-os2threads --enable-network --enable-pixelutils --enable-ffmpeg --disable-ffplay --enable-ffprobe --enable-avcodec --enable-avdevice --enable-avfilter --enable-avformat --enable-avresample --enable-avutil --enable-postproc --enable-swresample --enable-swscale --disable-doc --enable-libass --enable-bzlib --enable-gnutls --enable-fontconfig --enable-libfreetype --enable-libmp3lame --enable-iconv --enable-libtheora --enable-libssh --enable-vaapi --enable-libdrm --enable-vdpau --enable-libvorbis --enable-libvpx --enable-lzma --disable-opengl --disable-libmfx --disable-libaom --enable-libpulse --enable-sdl2 --enable-libsoxr --enable-libx264 --enable-libxvid --enable-libzimg --enable-zlib --enable-libopus --enable-libspeex --enable-libx265 --enable-libdav1d --disable-debug --enable-optimizations --disable-extra-warnings --disable-stripping
Unknown option "--enable-avresample".
See ./configure --help for available options.
builder for '/nix/store/jd9xs7h4q1ak0j5kxraq9difbjxyna8x-ffmpeg-5.0.drv' failed with exit code 1
error: build of '/nix/store/jd9xs7h4q1ak0j5kxraq9difbjxyna8x-ffmpeg-5.0.drv' failed
```
