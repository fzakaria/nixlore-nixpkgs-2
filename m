From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linux_xanmod, linux_xanmod_latest: update
Date: Tue, 02 Aug 2022 16:47:17 +0000
Message-ID: <183994.c1202977794@nixpkgs.nixlore.dev>
In-Reply-To: <183994@nixpkgs.nixlore.dev>
References: <183994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183994#issuecomment-1202977794
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`broadcom_sta` builds fine also:

build log
```
nixpkgs on xanmod took 52s ❯ NIXPKGS_ALLOW_UNFREE=1 nix build -L --impure --rebuild .#linuxKernel.packages.linux_xanmod_latest.broadcom_sta
broadcom-sta> unpacking sources
broadcom-sta> Makefile
broadcom-sta> lib/
broadcom-sta> lib/wlc_hybrid.o_shipped
broadcom-sta> lib/LICENSE.txt
broadcom-sta> src/
broadcom-sta> src/include/
broadcom-sta> src/include/typedefs.h
broadcom-sta> src/include/linuxver.h
broadcom-sta> src/include/bcmutils.h
broadcom-sta> src/include/siutils.h
broadcom-sta> src/include/packed_section_start.h
broadcom-sta> src/include/epivers.h
broadcom-sta> src/include/linux_osl.h
broadcom-sta> src/include/bcmendian.h
broadcom-sta> src/include/packed_section_end.h
broadcom-sta> src/include/pcicfg.h
broadcom-sta> src/include/bcmdefs.h
broadcom-sta> src/include/bcmcrypto/
broadcom-sta> src/include/bcmcrypto/tkhash.h
broadcom-sta> src/include/wlioctl.h
broadcom-sta> src/include/osl.h
broadcom-sta> src/shared/
broadcom-sta> src/shared/bcmwifi/
broadcom-sta> src/shared/bcmwifi/include/
broadcom-sta> src/shared/bcmwifi/include/bcmwifi_channels.h
broadcom-sta> src/shared/bcmwifi/include/bcmwifi_rates.h
broadcom-sta> src/shared/linux_osl.c
broadcom-sta> src/wl/
broadcom-sta> src/wl/sys/
broadcom-sta> src/wl/sys/wl_dbg.h
broadcom-sta> src/wl/sys/wlc_key.h
broadcom-sta> src/wl/sys/wl_linux.h
broadcom-sta> src/wl/sys/wl_linux.c
broadcom-sta> src/wl/sys/wlc_wowl.h
broadcom-sta> src/wl/sys/wl_iw.c
broadcom-sta> src/wl/sys/wlc_pub.h
broadcom-sta> src/wl/sys/wl_iw.h
broadcom-sta> src/wl/sys/wl_export.h
broadcom-sta> src/wl/sys/wl_cfg80211_hybrid.h
broadcom-sta> src/wl/sys/wlc_ethereal.h
broadcom-sta> src/wl/sys/wl_cfg80211_hybrid.c
broadcom-sta> src/wl/sys/wlc_utils.h
broadcom-sta> src/wl/sys/wlc_types.h
broadcom-sta> src/common/
broadcom-sta> src/common/include/
broadcom-sta> src/common/include/proto/
broadcom-sta> src/common/include/proto/bcmeth.h
broadcom-sta> src/common/include/proto/ieee80211_radiotap.h
broadcom-sta> src/common/include/proto/ethernet.h
broadcom-sta> src/common/include/proto/802.1d.h
broadcom-sta> src/common/include/proto/bcmip.h
broadcom-sta> src/common/include/proto/bcmevent.h
broadcom-sta> src/common/include/proto/802.11.h
broadcom-sta> src/common/include/proto/wpa.h
broadcom-sta> patching sources
broadcom-sta> applying patch /nix/store/hq8mrkmph7k60iigwl9js4cbkil6gqc0-i686-build-failure.patch
broadcom-sta> patching file src/shared/linux_osl.c
broadcom-sta> applying patch /nix/store/1x0famv0lh5sm6snqp24yx2zl9wf6nsz-license.patch
broadcom-sta> patching file src/wl/sys/wl_linux.c
broadcom-sta> Hunk #1 succeeded at 148 (offset -23 lines).
broadcom-sta> applying patch /nix/store/hcyi6qfss4pdpvfx9r24pvx0ky54f2i4-linux-4.7.patch
broadcom-sta> patching file src/wl/sys/wl_cfg80211_hybrid.c
broadcom-sta> applying patch /nix/store/1f9cbmz337wx9zp5c6cfpg0sbqjvp2pr-linux-4.8.patch
broadcom-sta> patching file src/wl/sys/wl_cfg80211_hybrid.c
broadcom-sta> Hunk #1 succeeded at 2386 (offset -2 lines).
broadcom-sta> Hunk #2 succeeded at 2496 (offset -2 lines).
broadcom-sta> Hunk #3 succeeded at 2928 (offset 4 lines).
broadcom-sta> applying patch /nix/store/0zxd3k5m6szqglq6pryknbvafjdp6n4c-linux-4.11.patch
broadcom-sta> patching file src/wl/sys/wl_cfg80211_hybrid.c
broadcom-sta> patching file src/wl/sys/wl_linux.c
broadcom-sta> Hunk #2 succeeded at 2454 (offset 1 line).
broadcom-sta> Hunk #3 succeeded at 2923 (offset 1 line).
broadcom-sta> applying patch /nix/store/ac970szch28zsd386fq2hj910gk7h90p-linux-4.12.patch
broadcom-sta> patching file src/wl/sys/wl_cfg80211_hybrid.c
broadcom-sta> applying patch /nix/store/ds2lqzrv692gc9dr0ivyg1j6rdinlwkw-linux-4.15.patch
broadcom-sta> patching file src/wl/sys/wl_linux.c
broadcom-sta> Hunk #2 succeeded at 2307 (offset 5 lines).
broadcom-sta> Hunk #3 succeeded at 2367 (offset 5 lines).
broadcom-sta> applying patch /nix/store/f3mq9wxpj3b2b2ycvcx2gzaipblc60kv-linux-5.1.patch
broadcom-sta> patching file src/wl/sys/wl_cfg80211_hybrid.c
broadcom-sta> Hunk #1 succeeded at 457 (offset 7 lines).
broadcom-sta> patching file src/wl/sys/wl_iw.c
broadcom-sta> applying patch /nix/store/mlw6n8pzqqpi2vsv5795d8kybflvdpch-linux-5.6.patch
broadcom-sta> patching file src/shared/linux_osl.c
broadcom-sta> Hunk #1 succeeded at 946 (offset 4 lines).
broadcom-sta> patching file src/wl/sys/wl_linux.c
broadcom-sta> Hunk #1 succeeded at 591 (offset 9 lines).
broadcom-sta> Hunk #2 succeeded at 788 (offset 9 lines).
broadcom-sta> Hunk #3 succeeded at 3375 (offset 28 lines).
broadcom-sta> applying patch /nix/store/rlh2zbi0v2dq186nk4nix1rgicf05fan-linux-5.9.patch
broadcom-sta> patching file src/wl/sys/wl_cfg80211_hybrid.c
broadcom-sta> patching file src/wl/sys/wl_iw.c
broadcom-sta> patching file src/wl/sys/wl_linux.c
broadcom-sta> patching file src/wl/sys/wl_linux.h
broadcom-sta> patching file src/wl/sys/wlc_pub.h
broadcom-sta> applying patch /nix/store/63h5g3h2acjb92wyamn5pghqd3p3zx2g-linux-5.17.patch
broadcom-sta> patching file src/wl/sys/wl_linux.c
broadcom-sta> Hunk #2 succeeded at 499 (offset 5 lines).
broadcom-sta> Hunk #3 succeeded at 656 (offset 12 lines).
broadcom-sta> Hunk #4 succeeded at 1862 (offset 17 lines).
broadcom-sta> Hunk #5 succeeded at 3043 (offset 23 lines).
broadcom-sta> applying patch /nix/store/1ip51s1p2h4ddvvg3rzwz3lbkmgigf02-linux-5.18.patch
broadcom-sta> patching file src/shared/linux_osl.c
broadcom-sta> applying patch /nix/store/i0hmh85fxnpclxdc4zyrwjh77qkpjxsc-pedantic-fix.patch
broadcom-sta> patching file src/shared/linux_osl.c
broadcom-sta> patching file src/wl/sys/wl_cfg80211_hybrid.c
broadcom-sta> patching file src/wl/sys/wl_iw.h
broadcom-sta> patching file src/wl/sys/wl_linux.c
broadcom-sta> applying patch /nix/store/2y20z5d2rg680q33llkjbsy1rrn77xb9-null-pointer-fix.patch
broadcom-sta> patching file src/wl/sys/wl_linux.c
broadcom-sta> Hunk #1 succeeded at 2227 (offset 70 lines).
broadcom-sta> applying patch /nix/store/2m9lvi88kwm3n1mka728zpva8nb54ybs-gcc.patch
broadcom-sta> patching file Makefile
broadcom-sta> Hunk #1 succeeded at 145 with fuzz 2 (offset 19 lines).
broadcom-sta> configuring
broadcom-sta> no configure script, doing nothing
broadcom-sta> building
broadcom-sta> build flags: SHELL=/nix/store/lj2bdg618093ny9505d0nzzjdq0fwp8a-bash-5.1-p16/bin/bash KBASE=/nix/store/x7da0hpzll040icgwxiqz5mhfiv4x5fh-linux-5.19.0-dev/lib/modules/5.19.0-xanmod1
broadcom-sta> KBUILD_NOPEDANTIC=1 make -C /nix/store/x7da0hpzll040icgwxiqz5mhfiv4x5fh-linux-5.19.0-dev/lib/modules/5.19.0-xanmod1/build M=`pwd`
broadcom-sta> make[1]: Entering directory '/nix/store/x7da0hpzll040icgwxiqz5mhfiv4x5fh-linux-5.19.0-dev/lib/modules/5.19.0-xanmod1/build'
broadcom-sta> CFG80211 API is prefered for this kernel version
broadcom-sta> Using CFG80211 API
broadcom-sta>   CC [M]  /build/broadcom-sta/src/shared/linux_osl.o
broadcom-sta>   CC [M]  /build/broadcom-sta/src/wl/sys/wl_linux.o
broadcom-sta>   CC [M]  /build/broadcom-sta/src/wl/sys/wl_iw.o
broadcom-sta>   CC [M]  /build/broadcom-sta/src/wl/sys/wl_cfg80211_hybrid.o
broadcom-sta>   LD [M]  /build/broadcom-sta/wl.o
broadcom-sta> CFG80211 API is prefered for this kernel version
broadcom-sta> Using CFG80211 API
broadcom-sta>   MODPOST /build/broadcom-sta/Module.symvers
broadcom-sta>   CC [M]  /build/broadcom-sta/wl.mod.o
broadcom-sta>   LD [M]  /build/broadcom-sta/wl.ko
broadcom-sta>   BTF [M] /build/broadcom-sta/wl.ko
broadcom-sta> Skipping BTF generation for /build/broadcom-sta/wl.ko due to unavailability of vmlinux
broadcom-sta> make[1]: Leaving directory '/nix/store/x7da0hpzll040icgwxiqz5mhfiv4x5fh-linux-5.19.0-dev/lib/modules/5.19.0-xanmod1/build'
broadcom-sta> installing
broadcom-sta> post-installation fixup
broadcom-sta> shrinking RPATHs of ELF executables and libraries in /nix/store/ry99kdxn9r7k85d1frv513idb24xrl30-broadcom-sta-6.30.223.271-5.19.0
broadcom-sta> shrinking /nix/store/ry99kdxn9r7k85d1frv513idb24xrl30-broadcom-sta-6.30.223.271-5.19.0/lib/modules/5.19.0-xanmod1/kernel/net/wireless/wl.ko
broadcom-sta> patchelf: wrong ELF type
broadcom-sta> strip is /nix/store/2vqbkw1s50pvk970k06wkzialgk7jp7v-gcc-wrapper-11.3.0/bin/strip
broadcom-sta> stripping (with command strip and flags -S) in /nix/store/ry99kdxn9r7k85d1frv513idb24xrl30-broadcom-sta-6.30.223.271-5.19.0/lib
broadcom-sta> patching script interpreter paths in /nix/store/ry99kdxn9r7k85d1frv513idb24xrl30-broadcom-sta-6.30.223.271-5.19.0
broadcom-sta> checking for references to /build/ in /nix/store/ry99kdxn9r7k85d1frv513idb24xrl30-broadcom-sta-6.30.223.271-5.19.0...
broadcom-sta> patchelf: wrong ELF type
```
