From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg-full broken on Darwin (libglslang not found in configure step)
Date: Thu, 20 May 2021 02:26:19 +0000
Message-ID: <123758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123758
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building ffmpeg-full on Darwin fails in the configure step, with the following error message:

```
configure flags: --disable-static --prefix=/nix/store/dhrqbjnamwz1xw3p9h463qbmmc76yq40-ffmpeg-full-4.4 --target_os=darwin --arch=x86_64 --enable-gpl --enable-version3 --disable-nonfree --enable-shared --enable-pic --cc=clang --disable-small --enable-runtime-cpudetect --disable-lto --enable-gray --enable-swscale-alpha --enable-hardcoded-tables --enable-safe-bitstream-reader --enable-pthreads --disable-w32threads --disable-os2threads --enable-network --enable-pixelutils --enable-ffmpeg --enable-ffplay --enable-ffprobe --enable-avcodec --enable-avdevice --enable-avfilter --enable-avformat --enable-avresample --enable-avutil --enable-postproc --enable-swresample --enable-swscale --enable-doc --disable-htmlpages --enable-manpages --disable-podpages --disable-txtpages --enable-bzlib --enable-libcelt --enable-libdav1d --disable-libfdk-aac --disable-libflite --enable-fontconfig --enable-libfreetype --enable-frei0r --enable-libfribidi --enable-libgme --enable-gnutls --enable-libgsm --enable-ladspa --enable-libmp3lame --enable-libaom --enable-libass --enable-libbluray --enable-libbs2b --disable-libdc1394 --enable-iconv --disable-libjack --disable-libmfx --disable-libmodplug --enable-libmysofa --enable-libopus --enable-librsvg --enable-libsrt --enable-libssh --enable-libtheora --disable-libv4l2 --disable-vaapi --enable-vdpau --enable-libvorbis --enable-libvmaf --enable-libvpx --enable-libwebp --enable-xlib --enable-libxcb --enable-libxcb-shm --enable-libxcb-xfixes --enable-libxcb-shape --enable-lzma --disable-nvenc --enable-openal --enable-libopencore-amrnb --disable-opengl --enable-libopenjpeg --disable-openssl --disable-libpulse --disable-librav1e --enable-libsvtav1 --enable-librtmp --enable-sdl2 --enable-libsoxr --enable-libspeex --disable-libvidstab --enable-libvo-amrwbenc --enable-libx264 --enable-libx265 --enable-libxavs --enable-libxvid --enable-libzmq --enable-zlib --disable-vulkan --enable-libglslang --disable-debug --enable-optimizations --disable-extra-warnings --disable-stripping
ERROR: libglslang not found

If you think configure made a mistake, make sure you are using the latest
version from Git.  If the latest version fails, report the problem to the
ffmpeg-user@ffmpeg.org mailing list or IRC #ffmpeg on irc.freenode.net.
Include the log file "ffbuild/config.log" produced by configure as this will help
solve the problem.
builder for '/nix/store/pd9ngrphk41y9chssqsg3bxix072bjyv-ffmpeg-full-4.4.drv' failed with exit code 1
error: build of '/nix/store/24312m1qrv45r0zgmb1b6nyaj7x6gm88-bash-interactive-4.4-p23.drv', '/nix/store/pd9ngrphk41y9chssqsg3bxix072bjyv-ffmpeg-full-4.4.drv' failed
```

**To Reproduce**
Steps to reproduce the behavior:
```
nix-shell -p ffmpeg-full -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/a39809ade0121f374126b5b499173930672b3736.tar.gz
```

**Expected behavior**
ffmpeg-full should build, and nix-shell should display a shell prompt.

**Additional context**
This library was added to the ffmpeg-full build inputs in #120482.  @primeos suggests that it might actually be `libglslang` which is broken on Darwin, causing the headers not to be found by the `ffmpeg-full` build.

**Notify maintainers**

glslang: @ralith
ffmpeg-full: @codyopel 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- nixpkgs.ffmpeg-full
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123758
