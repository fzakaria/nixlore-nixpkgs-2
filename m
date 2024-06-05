From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box86: init at 0.2.6
Date: Wed, 05 Jun 2024 00:31:24 +0000
Message-ID: <174113.c2148625747@nixpkgs.nixlore.dev>
In-Reply-To: <174113@nixpkgs.nixlore.dev>
References: <174113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174113#issuecomment-2148625747
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with @OPNA2608's [comment](https://github.com/NixOS/nixpkgs/pull/173987#issuecomment-1134330893) in the box64 merge request I tried to run `vectoroids` with box86:
```bash
# Fetch target game
nix build -f "<nixpkgs>" --argstr system "i686-linux" vectoroids
mv result vectoroids

# Fetch & expose native libraries for game
for lib in SDL SDL_image SDL_mixer; do
  export LD_LIBRARY_PATH="${LD_LIBRARY_PATH-}${LD_LIBRARY_PATH:+:}$(nix-build "<nixpkgs>" --no-out-link -A $lib)/lib"
done

box86 ./vectoroids/bin/vectoroids
```
but no luck
```bash
zsh ❯ BOX86_LOG=1 box86 ./vectoroids32/bin/vectoroids                                                                                                                                                   03:37:14
Debug level is 1
Dynarec for ARMv8, with extension: HALF FAST_MULT EDSP NEON VFPv4 IDIVA AES PMULL PageSize:4096 Running on Neoverse-N1 with 4 Cores
Box86 with Dynarec v0.3.6 nogit built on Jan  1 1980 00:00:00
Using default BOX86_LD_LIBRARY_PATH: ./:lib/:lib32/:x86/:i686/
Using default BOX86_PATH: ./:bin/
Counted 105 Env var
Looking for ./vectoroids32/bin/vectoroids
Rename process to "vectoroids"
Error initializing native libSDL-1.2.so.0 (last dlerror is libSDL-1.2.so.0: wrong ELF class: ELFCLASS64)
Using emulated /nix/store/larw11ibzfichszy5qq59g3x3lpbq7s1-SDL-1.2.15/lib/libSDL-1.2.so.0
Using native(wrapped) libpthread.so.0
Error initializing native libSDL_mixer-1.2.so.0 (last dlerror is libSDL_mixer-1.2.so.0: wrong ELF class: ELFCLASS64)
Using emulated /nix/store/82dbpsa8r68z5zq5nq2c41x73j55l5ln-SDL_mixer-1.2.12/lib/libSDL_mixer-1.2.so.0
Error initializing native libSDL_image-1.2.so.0 (last dlerror is libSDL_image-1.2.so.0: wrong ELF class: ELFCLASS64)
Using emulated /nix/store/78x0hzdk604nqnc51zzd8y1xx648xks7-SDL_image-1.2.12/lib/libSDL_image-1.2.so.0
Using native(wrapped) libc.so.6
Using native(wrapped) ld-linux.so.2
Using native(wrapped) librt.so.1
Using native(wrapped) libdl.so.2
Using native(wrapped) libm.so.6
Using native(wrapped) libbsd.so.0
Error initializing native libX11.so.6 (last dlerror is libX11.so.6: cannot open shared object file: No such file or directory)
Using emulated /nix/store/4xipdigyilgf1yz0hny1rnnx432nvdyy-libX11-1.8.9/lib/libX11.so.6
Error initializing native libXext.so.6 (last dlerror is libXext.so.6: cannot open shared object file: No such file or directory)
Using emulated /nix/store/hqbbbjskn7xcmd3qfjiaamff5klnhpl5-libXext-1.3.6/lib/libXext.so.6
Error initializing native libXrandr.so.2 (last dlerror is libXrandr.so.2: cannot open shared object file: No such file or directory)
Using emulated /nix/store/p82algg5dhxg2j6pj42wg6z2dcv08n62-libXrandr-1.5.4/lib/libXrandr.so.2
Error initializing native libXrender.so.1 (last dlerror is libXrender.so.1: cannot open shared object file: No such file or directory)
Using emulated /nix/store/ycxxslzr1wd0dxmm30vkld0ggd3pm4fc-libXrender-0.9.11/lib/libXrender.so.1
Error initializing native libxcb.so.1 (last dlerror is libxcb.so.1: cannot open shared object file: No such file or directory)
Using emulated /nix/store/9jj6c8b2ppib69pmx9pf51br2jplra0p-libxcb-1.17.0/lib/libxcb.so.1
Error initializing native libXau.so.6 (last dlerror is libXau.so.6: cannot open shared object file: No such file or directory)
Using emulated /nix/store/iqwyv6sm1r4g19g4fyhq6ibl788hp1vh-libXau-1.0.11/lib/libXau.so.6
Error initializing native libXdmcp.so.6 (last dlerror is libXdmcp.so.6: cannot open shared object file: No such file or directory)
Using emulated /nix/store/lzvcjw95sb0fhrm6frb7ja3m2jv471vs-libXdmcp-1.1.5/lib/libXdmcp.so.6
Look for ioperm in loaded elfs
Found symbol with version GLIBC_2.4, value = 0xf7b1fa08
Using emulated /nix/store/g0fdws3gn86qz9wd01sxjbw3zgkm8dm8-libmikmod-3.3.11.1/lib/libmikmod.so.3
Error initializing native libpulse-simple.so.0 (last dlerror is libpulse-simple.so.0: cannot open shared object file: No such file or directory)
Using emulated /nix/store/fcqc9drz59b9c32pbmy2nc48rl9nhmfk-libpulseaudio-17.0/lib/libpulse-simple.so.0
Error initializing native libpulse.so.0 (last dlerror is libpulse.so.0: cannot open shared object file: No such file or directory)
Using emulated /nix/store/fcqc9drz59b9c32pbmy2nc48rl9nhmfk-libpulseaudio-17.0/lib/libpulse.so.0
Using emulated /nix/store/7qwg99vm3g2kcrs4q6r6iydj8q359pki-fluidsynth-2.3.5/lib/libfluidsynth.so.3
Error initializing native libvorbisfile.so.3 (last dlerror is libvorbisfile.so.3: cannot open shared object file: No such file or directory)
Using emulated /nix/store/31h24awcs3da85a4vkyrh0lsdp1c5y41-libvorbis-1.3.7/lib/libvorbisfile.so.3
Error initializing native libvorbis.so.0 (last dlerror is libvorbis.so.0: cannot open shared object file: No such file or directory)
Using emulated /nix/store/31h24awcs3da85a4vkyrh0lsdp1c5y41-libvorbis-1.3.7/lib/libvorbis.so.0
Error initializing native libogg.so.0 (last dlerror is libogg.so.0: cannot open shared object file: No such file or directory)
Using emulated /nix/store/jzja9kwpzxvjknmpnd8cynzzbqahr3hd-libogg-1.3.5/lib/libogg.so.0
Error initializing native libsmpeg-0.4.so.0 (last dlerror is libsmpeg-0.4.so.0: cannot open shared object file: No such file or directory)
Using emulated /nix/store/af3ivdh2b082fr82hd9jpvmpmbbbksxx-smpeg-0.4.5/lib/libsmpeg-0.4.so.0
Error initializing native libasound.so.2 (last dlerror is libasound.so.2: cannot open shared object file: No such file or directory)
Using emulated /nix/store/7qq482zhnz9s8blff7p6gpgzphk1bvwm-alsa-lib-1.2.11/lib/libasound.so.2
Using emulated /nix/store/fcqc9drz59b9c32pbmy2nc48rl9nhmfk-libpulseaudio-17.0/lib/pulseaudio/libpulsecommon-17.0.so
Error initializing native libdbus-1.so.3 (last dlerror is libdbus-1.so.3: cannot open shared object file: No such file or directory)
Using emulated /nix/store/xhbbj2cy3s7i8mgjqd0nr6lfbb8v3a0f-dbus-1.14.10-lib/lib/libdbus-1.so.3
Error initializing native libsndfile.so.1 (last dlerror is libsndfile.so.1: cannot open shared object file: No such file or directory)
Using emulated /nix/store/yggvi2zcrlqi7vbx106hf5jl9j4y7cph-libsndfile-1.2.2/lib/libsndfile.so.1
Using emulated /nix/store/3pl1crw1rwp0lz5p6lnq7kz2vlcxayk8-flac-1.4.3/lib/libFLAC.so.12
Using emulated /nix/store/31h24awcs3da85a4vkyrh0lsdp1c5y41-libvorbis-1.3.7/lib/libvorbisenc.so.2
Using emulated /nix/store/2m0ngng1iy80h65052chw7mn18qbgq0w-libopus-1.5.2/lib/libopus.so.0
Error initializing native libmpg123.so.0 (last dlerror is libmpg123.so.0: cannot open shared object file: No such file or directory)
Using emulated /nix/store/gkxl8p76ls3xb10kdbzhxslxdmxr1q0i-libmpg123-1.32.6/lib/libmpg123.so.0
Using emulated /nix/store/96yhv1xnyda1gya3cfv5358kli40d6ml-lame-3.100-lib/lib/libmp3lame.so.0
Using emulated /nix/store/bqbspr9ag09z37svsnyqb94kf2fxp5wv-systemd-minimal-255.6/lib/libsystemd.so.0
Error initializing native libcap.so.2 (last dlerror is libcap.so.2: cannot open shared object file: No such file or directory)
Using emulated /nix/store/8dyf7cdhhcvzcdsm0lg7nhikw6qi47vj-libcap-2.69-lib/lib/libcap.so.2
Warning: Global Symbol mempool_enabled not found, cannot apply R_386_GLOB_DAT @0x63be1fa8 ((nil)) in /nix/store/bqbspr9ag09z37svsnyqb94kf2fxp5wv-systemd-minimal-255.6/lib/libsystemd.so.0
Warning: Global Symbol g_get_application_name not found, cannot apply R_386_GLOB_DAT @0x6374ffc8 ((nil)) in /nix/store/fcqc9drz59b9c32pbmy2nc48rl9nhmfk-libpulseaudio-17.0/lib/pulseaudio/libpulsecommon-17.0.so
Using native(wrapped) libgomp.so.1
Error initializing native libglib-2.0.so.0 (last dlerror is libglib-2.0.so.0: cannot open shared object file: No such file or directory)
Using emulated /nix/store/k8jmslsnw436vfqwxh7fglyx8shi39sq-glib-2.80.2/lib/libglib-2.0.so.0
Error initializing native libgthread-2.0.so.0 (last dlerror is libgthread-2.0.so.0: cannot open shared object file: No such file or directory)
Using emulated /nix/store/k8jmslsnw436vfqwxh7fglyx8shi39sq-glib-2.80.2/lib/libgthread-2.0.so.0
Using emulated /nix/store/4n2z2zmg8kybn4x0mgphfi5qk9x7z6qp-libjack2-1.9.22/lib/libjack.so.0
Using emulated /nix/store/1yrb3kl3wsfv77l9yxarxks69178fz0w-gcc-13.2.0-lib/lib/libstdc++.so.6
Warning: Mmap64 for (@0x64c3c000 0x2b12c) for elf "/nix/store/1yrb3kl3wsfv77l9yxarxks69178fz0w-gcc-13.2.0-lib/lib/libgcc_s.so.1" returned 0xf7696000(0xf7696000/0x1000) instead
Using emulated /nix/store/1yrb3kl3wsfv77l9yxarxks69178fz0w-gcc-13.2.0-lib/lib/libgcc_s.so.1
Using emulated /nix/store/qqf0gw5f9s473dbg0nwcaqq4cw5r0hjf-pcre2-10.43/lib/libpcre2-8.so.0
Warning: Global Symbol __lsan_ignore_object not found, cannot apply R_386_GLOB_DAT @0x63e69fac ((nil)) in /nix/store/k8jmslsnw436vfqwxh7fglyx8shi39sq-glib-2.80.2/lib/libglib-2.0.so.0
Warning: Global Symbol __lsan_enable not found, cannot apply R_386_GLOB_DAT @0x63e69ff0 ((nil)) in /nix/store/k8jmslsnw436vfqwxh7fglyx8shi39sq-glib-2.80.2/lib/libglib-2.0.so.0
Using emulated /nix/store/dfqcmgbv6glgiyc0z790zpfwsg518nsa-celt-0.11.3/lib/libcelt0.so.2
Using emulated /nix/store/x3jj0f6c6gv77rg0mrcy50578416d1hi-libsamplerate-0.2.2/lib/libsamplerate.so.0
Warning: Global Symbol _ZN9__gnu_cxx21zoneinfo_dir_overrideEv not found, cannot apply R_386_GLOB_DAT @0x646618f0 ((nil)) in /nix/store/1yrb3kl3wsfv77l9yxarxks69178fz0w-gcc-13.2.0-lib/lib/libstdc++.so.6
Error initializing native libpng16.so.16 (last dlerror is libpng16.so.16: cannot open shared object file: No such file or directory)
Using emulated /nix/store/mx3hmwh1v2jk3ag0hjqd8bg2zjqj459k-libpng-apng-1.6.43/lib/libpng16.so.16
Error initializing native libjpeg.so.62 (last dlerror is libjpeg.so.8: cannot open shared object file: No such file or directory)
Using emulated /nix/store/hk7z9rya12y17zdly57hzpkra21q6fap-libjpeg-turbo-3.0.3/lib/libjpeg.so.62
Using emulated /nix/store/4yf2niy33dx269f2xjl1m05m7ixdvbh1-libtiff-4.6.0/lib/libtiff.so.6
Error initializing native libz.so.1 (last dlerror is libz.so.1: cannot open shared object file: No such file or directory)
Using emulated /nix/store/54r7sp42g5461dbfrfnqpzmxmlhapwna-zlib-1.3.1/lib/libz.so.1
Using emulated /nix/store/brbgfz88hap75yr287iwxy7jlnh03r8z-xz-5.4.6/lib/liblzma.so.5
Using emulated /nix/store/9nsfr6j6rikr1ba4rzpdnyni0d8pc12b-lerc-4.0.0/lib/libLerc.so.4
Using emulated /nix/store/5d4alyy9w5zhmzb40p33db57m6n89mjm-libdeflate-1.20/lib/libdeflate.so.0
Error: PltResolver: Symbol __isoc23_strtoul(ver 3: __isoc23_strtoul@GLIBC_2.38) not found, cannot apply R_386_JMP_SLOT 0x60f2e008 (0x60f0b056) in /nix/store/9jj6c8b2ppib69pmx9pf51br2jplra0p-libxcb-1.17.0/lib/libxcb.so.1
```
Are there other libraries for 32bit that I should expose?
if I build vectoroids for 64 bit
```bash
nix build -f "<nixpkgs>" --argstr system "x86_64-linux" vectoroids
```
and try to run with box86, it fails and launches with box64 instead:
```bash
❯ box86 ./vectoroids/bin/vectoroids
Box86 with Dynarec v0.3.6 nogit built on Jan  1 1980 00:00:00
Error: reading elf header of /nix/store/4s01xi2pxh6iqpdkrls96bx26zinfd2q-vectoroids-1.1.0/bin/vectoroids, trying to launch using box64 instead
[...]
```
