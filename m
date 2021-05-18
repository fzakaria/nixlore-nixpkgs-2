From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: add vulkan and glslang features
Date: Tue, 18 May 2021 20:15:53 +0000
Message-ID: <120482.c843524932@nixpkgs.nixlore.dev>
In-Reply-To: <120482@nixpkgs.nixlore.dev>
References: <120482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120482#issuecomment-843524932
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is the right place to report this, but I experienced an ffmpeg-full build error on darwin and the error message seems to point to `libglslang`:

```
❯ nix-env -iA nixpkgs.ffmpeg-full
installing 'ffmpeg-full-4.4'
these derivations will be built:
  /nix/store/pd9ngrphk41y9chssqsg3bxix072bjyv-ffmpeg-full-4.4.drv
building '/nix/store/pd9ngrphk41y9chssqsg3bxix072bjyv-ffmpeg-full-4.4.drv'...
unpacking sources
unpacking source archive /nix/store/6a0ghyfms7nm8db2q1pvgvb38h838psi-ffmpeg-4.4.tar.bz2
source root is ffmpeg-4.4
setting SOURCE_DATE_EPOCH to timestamp 1617917322 of file ffmpeg-4.4/VERSION
patching sources
patching script interpreter paths in .
./tools/clean-diff: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./tools/libav-merge-next-commit: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./tools/make_chlayout_test: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/nr7jmhzbz8xsjz9r28x4cyf9p08x80yz-perl-5.32.1/bin/perl"
./tools/cl2c: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./tools/unwrap-diff: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./tools/gen-rc: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./tools/plotframes: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/nr7jmhzbz8xsjz9r28x4cyf9p08x80yz-perl-5.32.1/bin/perl"
./tools/patcheck: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./tools/murge: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./tools/missing_codec_desc: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./tools/dvd2concat: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/nr7jmhzbz8xsjz9r28x4cyf9p08x80yz-perl-5.32.1/bin/perl"
./tools/target_dec_fate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./tools/bisect-create: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./compat/cuda/ptx2c.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./compat/windows/mslink: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./compat/windows/makedef: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./compat/solaris/make_sunver.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/nr7jmhzbz8xsjz9r28x4cyf9p08x80yz-perl-5.32.1/bin/perl"
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./tests/copycooker.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./tests/fate.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./tests/fate/source-check.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./tests/fate-run.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./ffbuild/pkgconfig_generate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./ffbuild/version.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
./doc/doxy-wrapper.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/0hjiwn27k8av06bj17rykr4d5qfs7l29-bash-4.4-p23/bin/sh"
configuring
configure flags: --disable-static --prefix=/nix/store/dhrqbjnamwz1xw3p9h463qbmmc76yq40-ffmpeg-full-4.4 --target_os=darwin --arch=x86_64 --enable-gpl --enable-version3 --disable-nonfree --enable-shared --enable-pic --cc=clang --disable-small --enable-runtime-cpudetect --disable-lto --enable-gray --enable-swscale-alpha --enable-hardcoded-tables --enable-safe-bitstream-reader --enable-pthreads --disable-w32threads --disable-os2threads --enable-network --enable-pixelutils --enable-ffmpeg --enable-ffplay --enable-ffprobe --enable-avcodec --enable-avdevice --enable-avfilter --enable-avformat --enable-avresample --enable-avutil --enable-postproc --enable-swresample --enable-swscale --enable-doc --disable-htmlpages --enable-manpages --disable-podpages --disable-txtpages --enable-bzlib --enable-libcelt --enable-libdav1d --disable-libfdk-aac --disable-libflite --enable-fontconfig --enable-libfreetype --enable-frei0r --enable-libfribidi --enable-libgme --enable-gnutls --enable-libgsm --enable-ladspa --enable-libmp3lame --enable-libaom --enable-libass --enable-libbluray --enable-libbs2b --disable-libdc1394 --enable-iconv --disable-libjack --disable-libmfx --disable-libmodplug --enable-libmysofa --enable-libopus --enable-librsvg --enable-libsrt --enable-libssh --enable-libtheora --disable-libv4l2 --disable-vaapi --enable-vdpau --enable-libvorbis --enable-libvmaf --enable-libvpx --enable-libwebp --enable-xlib --enable-libxcb --enable-libxcb-shm --enable-libxcb-xfixes --enable-libxcb-shape --enable-lzma --disable-nvenc --enable-openal --enable-libopencore-amrnb --disable-opengl --enable-libopenjpeg --disable-openssl --disable-libpulse --disable-librav1e --enable-libsvtav1 --enable-librtmp --enable-sdl2 --enable-libsoxr --enable-libspeex --disable-libvidstab --enable-libvo-amrwbenc --enable-libx264 --enable-libx265 --enable-libxavs --enable-libxvid --enable-libzmq --enable-zlib --disable-vulkan --enable-libglslang --disable-debug --enable-optimizations --disable-extra-warnings --disable-stripping
ERROR: libglslang not found

If you think configure made a mistake, make sure you are using the latest
version from Git.  If the latest version fails, report the problem to the
ffmpeg-user@ffmpeg.org mailing list or IRC #ffmpeg on irc.freenode.net.
Include the log file "ffbuild/config.log" produced by configure as this will help
solve the problem.
builder for '/nix/store/pd9ngrphk41y9chssqsg3bxix072bjyv-ffmpeg-full-4.4.drv' failed with exit code 1
error: build of '/nix/store/pd9ngrphk41y9chssqsg3bxix072bjyv-ffmpeg-full-4.4.drv' failed
```

I built this with `nixpkgs` at a39809ade012.
