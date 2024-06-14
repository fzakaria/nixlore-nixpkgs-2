From: "fondfinnel" <fondfinnel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: handbrake: cant build its ffmpeg
Date: Fri, 14 Jun 2024 22:02:38 +0000
Message-ID: <211297.c2168819154@nixpkgs.nixlore.dev>
In-Reply-To: <211297@nixpkgs.nixlore.dev>
References: <211297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211297#issuecomment-2168819154
X-GitHub-Login: fondfinnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here to report the same issues, specifically seems to fail with `ffmpeg-full-7.0`. 

Here's the errors:
```
error: builder for '/nix/store/lyfnfmviqby51zksk6z466pdmkqbm04h-ffmpeg-full-7.0.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: configurePhase
       > patching script interpreter paths in ./configure
       > configure flags: --disable-static --prefix=/nix/store/qfahdzg79sip3rhp72bnyl67whyb25c4-ffmpeg-full-7.0 --target_os=linux --arch=x86_64 --pkg-config=pkg-config --enable-gpl --enable-version3 --disable-nonfree --disable-static --enable-shared --enable-pic --disable-thumb --disable-small --enable-runtime-cpudetect --enable-gray --enable-swscale-alpha --enable-hardcoded-tables --enable-safe-bitstream-reader --enable-pthreads --disable-w32threads --disable-os2threads --enable-network --enable-pixelutils --datadir=/nix/store/n5r1zgf5yhrkhji2mkfmiya6jmhsb1g6-ffmpeg-full-7.0-data/share/ffmpeg --enable-ffmpeg --enable-ffplay --enable-ffprobe --bindir=/nix/store/nwrknsdv592a6k0qzs30b8wy30fbmwcq-ffmpeg-full-7.0-bin/bin --enable-avcodec --enable-avdevice --enable-avfilter --enable-avformat --enable-avutil --enable-postproc --enable-swresample --enable-swscale --libdir=/nix/store/j6zk8b788zgia1cpw6wqyb2lc0vi76l7-ffmpeg-full-7.0-lib/lib --incdir=/nix/store/mh430q916hzq9zk34lifz2xfcm8wxbni-ffmpeg-full-7.0-dev/include --enable-doc --enable-htmlpages --enable-manpages --mandir=/nix/store/in3rf1rz0chkbs1yhycfy6wdqm601q69-ffmpeg-full-7.0-man/share/man --enable-podpages --enable-txtpages --docdir=/nix/store/826smq7bjdlm5118ddlb294cc6hxfwni-ffmpeg-full-7.0-doc/share/doc/ffmpeg --enable-alsa --enable-libaom --disable-appkit --enable-libaribcaption --enable-libass --disable-audiotoolbox --disable-avfoundation --enable-avisynth --enable-libbluray --enable-libbs2b --enable-bzlib --enable-libcaca --enable-libcelt --enable-chromaprint --enable-libcodec2 --disable-coreimage --enable-cuda --enable-cuda-llvm --enable-cuvid --enable-libdav1d --enable-libdc1394 --enable-libdrm --enable-libdvdnav --enable-libdvdread --disable-libfdk-aac --enable-ffnvcodec --enable-libflite --enable-fontconfig --enable-libfontconfig --enable-libfreetype --enable-frei0r --enable-libfribidi --enable-libgme --enable-gnutls --enable-libgsm --enable-libharfbuzz --enable-iconv --enable-libjack --enable-libjxl --enable-ladspa --enable-lzma --enable-libmfx --enable-libmodplug --enable-libmp3lame --enable-libmysofa --enable-nvdec --enable-nvenc --enable-openal --enable-opencl --enable-libopencore-amrnb --enable-libopencore-amrwb --enable-opengl --enable-libopenh264 --enable-libopenjpeg --enable-libopenmpt --enable-libopus --enable-libplacebo --enable-libpulse --enable-libqrencode --enable-libquirc --enable-librav1e --enable-librtmp --enable-libsmbclient --enable-sdl2 --enable-libshaderc --enable-libsoxr --enable-libspeex --enable-libsrt --enable-libssh --enable-librsvg --enable-libsvtav1 --disable-libtensorflow --enable-libtheora --enable-libv4l2 --enable-v4l2-m2m --enable-vaapi --enable-vdpau --disable-libvpl --disable-videotoolbox --enable-libvidstab --enable-libvmaf --enable-libvo-amrwbenc --enable-libvorbis --enable-libvpx --enable-vulkan --enable-libwebp --enable-libx264 --enable-libx265 --enable-libxavs --enable-libxcb --enable-libxcb-shape --enable-libxcb-shm --enable-libxcb-xfixes --enable-libxevd --enable-libxeve --enable-xlib --enable-libxml2 --enable-libxvid --enable-libzimg --enable-zlib --enable-libzmq --disable-debug --enable-optimizations --disable-extra-warnings --disable-stripping
       > ERROR: xevd >= 0.4.1 not found using pkg-config
       >
       > If you think configure made a mistake, make sure you are using the latest
       > version from Git.  If the latest version fails, report the problem to the
       > ffmpeg-user@ffmpeg.org mailing list or IRC #ffmpeg on irc.libera.chat.
       > Include the log file "ffbuild/config.log" produced by configure as this will help
       > solve the problem.
       For full logs, run 'nix log /nix/store/lyfnfmviqby51zksk6z466pdmkqbm04h-ffmpeg-full-7.0.drv'.
error: 1 dependencies of derivation '/nix/store/64ng1kjiz2lc8aqgyri28vs87dzfzrhj-handbrake-1.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fha7z6xi08wwx00gqwxr5yjj52pijnvv-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cwi97rcb0la390m1gm23s9wlisnxhhhw-nixos-system-NateNix-24.11.20240612.57d6973.drv' failed to build
```

Results of `nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240612.57d6973`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/dydg48djlykksz8cxq0xjplyxpa9pvf4-source`
```

Might be worth reopening.
