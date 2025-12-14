From: "kshen000" <kshen000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sun, 14 Dec 2025 20:29:30 +0000
Message-ID: <225743.c3652002583@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3652002583
X-GitHub-Login: kshen000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@kshen000](https://github.com/kshen000) I'm not sure why that fails on your machine, as it's passing on the 25.11 release branch and the failure doesn't appear related to the overlay.
>
> Maybe you can just disable gtksourceview's tests to proceed? Try adding this to nixpkgs.overlays in your config:
>
> (final: prev: {
>   gtksourceview5 = prev.gtksourceview5.overrideAttrs (oa: {
>     doCheck = false;
>   });
> })

Thanks for the reply. I went back and did the following to isolate the build failure. I enabled the kernel patches first and did one generation of rebuild. That was successful. Then on top the kernel patches, I enabled the overlays for libcamera. That build failed for gjs. The failure messages are as follows:
```
78/78 gjs:Scripts / CommandLine                        TIMEOUT        30.07s   55 subtests passed
>>> G_FILENAME_ENCODING=latin1 GI_TYPELIB_PATH=/build/gjs-1.86.0/build:/build/gjs-1.86.0/build/subprojects/gobject-introspection-tests:/build/gjs-1.86.0/build/installed-tests/js:/build/gjs-1.86.0/build/installed-tests/js/libgjstesttools:/build/gjs-1.86.0/build/subprojects/glib/girepository/introspection:/nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib/girepository-1.0:/nix/store/k541jwmqb4gi44c77y9cb9x7p84r5fzd-gobject-introspection-wrapped-1.86.0/lib/girepository-1.0:/nix/store/ildy6f9q59c8c4imgwcbdbf3xc9dnc5j-at-spi2-core-2.58.1/lib/girepository-1.0:/nix/store/cfnas28yx8ni9izjmk3f9hgwzin798nl-gdk-pixbuf-2.44.4/lib/girepository-1.0:/nix/store/6546hslddlnvg5fmx8vv3man2blcprib-gsettings-desktop-schemas-49.1/lib/girepository-1.0:/nix/store/8mk1lafnnrx0a6lvjh69afm8w3i4pvqx-harfbuzz-12.1.0/lib/girepository-1.0:/nix/store/2ryq506h3bjvkrbydqjrr5b4id9m63a3-pango-1.57.0/lib/girepository-1.0:/nix/store/cs86fhm7hsgxm20m826cl5qqc4nyg33s-gtk+3-3.24.51/lib/girepository-1.0:/nix/store/gypxcal0nkcziw5jmxdbq1sgjx30z7h3-graphene-1.10.8/lib/girepository-1.0:/nix/store/h6ql4h30qkp8g3rwsiflv951plyifajq-gtk4-4.20.3/lib/girepository-1.0:/nix/store/r5372fqgyfzdpp2x8qzh4l649ljs7vkl-gobject-introspection-1.86.0/lib/girepository-1.0 G_SLICE=always-malloc GJS_DEBUG_OUTPUT=stderr MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.86.0/installed-tests/extra/tsan.supp GSETTINGS_BACKEND=memory UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GJS_DEBUG_TOPICS='' GSETTINGS_SCHEMA_DIR=/build/gjs-1.86.0/build/installed-tests/js MALLOC_PERTURB_=254 ASAN_OPTIONS=intercept_tls_get_addr=0 GJS_PATH='' NO_AT_BRIDGE=1 LC_ALL=C.utf8 MESON_TEST_ITERATION=1 GJS_USE_UNINSTALLED_FILES=1 DYLD_LIBRARY_PATH=/build/gjs-1.86.0/build:/build/gjs-1.86.0/build/subprojects/gobject-introspection-tests:/build/gjs-1.86.0/build/installed-tests/js:/build/gjs-1.86.0/build/installed-tests/js/libgjstesttools ENABLE_GTK=yes LD_LIBRARY_PATH=/build/gjs-1.86.0/build/:/build/gjs-1.86.0/build:/build/gjs-1.86.0/build/subprojects/gobject-introspection-tests:/build/gjs-1.86.0/build/installed-tests/js:/build/gjs-1.86.0/build/installed-tests/js/libgjstesttools:/build/gjs-1.86.0/build/subprojects/glib/glib:/build/gjs-1.86.0/build/subprojects/glib/gobject:/build/gjs-1.86.0/build/subprojects/glib/gio:/build/gjs-1.86.0/build/subprojects/glib/girepository LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.86.0/installed-tests/extra/lsan.supp TOP_BUILDDIR=/build/gjs-1.86.0/build G_DEBUG=fatal-warnings,fatal-criticals GSK_RENDERER=gl /build/gjs-1.86.0/installed-tests/scripts/testCommandLine.sh
 ✀
stderr:
Trace/breakpoint trap (core dumped)
Trace/breakpoint trap (core dumped)
Gjs-Message: 10:29:31.986: Profiler started
Gjs-Message: 10:29:33.221: Profiler stopped
Gjs-Message: 10:29:33.360: Profiler started
Gjs-Message: 10:29:35.038: Profiler stopped
Gjs-Message: 10:29:35.179: Profiler started
Gjs-Message: 10:29:36.503: Profiler stopped
Trace/breakpoint trap (core dumped)
Trace/breakpoint trap (core dumped)

(gjs-console:2811): Gjs-CRITICAL **: 10:29:42.092: Attempting to run a JS callback during garbage collection. This is most likely caused by destroying a Clutter actor or GTK widget with ::destroy signal connected, or using the destroy(), dispose(), or remove() vfuncs. Because it would crash the application, it has been blocked.
The offending callback was destroy(), a vfunc.
== Stack trace for context 0x55555558d170 ==
Gjs-Message: 10:29:44.063: Wrote coverage statistics to /build/gjs-1.86.0/build/coverage.lcov
Trace/breakpoint trap (core dumped)



Summary of Failures:

78/78 gjs:Scripts / CommandLine                TIMEOUT        30.07s   55 subtests passed

Ok:                77
Fail:              0
Timeout:           1

Full log written to /build/gjs-1.86.0/build/meson-logs/testlog.txt
building '/nix/store/4qhqws72k4jw61pk54bhv7m8mg9j7xb0-gtkmm-4.20.0.drv'...
error: Cannot build '/nix/store/zm77fawgq1cwm0dasmfxzlydddag1mn0-gjs-1.86.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/fl011gs2x30n3sa9lhw8h6rcalvdl5h3-gjs-1.86.0-installedTests
         /nix/store/l8mnq7mpn659pk868l0mbn20xvfwy9q6-gjs-1.86.0-debug
         /nix/store/ll4xqkxqc69q7by9sdaqkfdknmy2pas0-gjs-1.86.0-dev
         /nix/store/p181f06nslhicci9w0di87vkagnb06z9-gjs-1.86.0
error: Cannot build '/nix/store/zm77fawgq1cwm0dasmfxzlydddag1mn0-gjs-1.86.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/fl011gs2x30n3sa9lhw8h6rcalvdl5h3-gjs-1.86.0-installedTests
         /nix/store/l8mnq7mpn659pk868l0mbn20xvfwy9q6-gjs-1.86.0-debug
         /nix/store/ll4xqkxqc69q7by9sdaqkfdknmy2pas0-gjs-1.86.0-dev
         /nix/store/p181f06nslhicci9w0di87vkagnb06z9-gjs-1.86.0
error: Cannot build '/nix/store/snz99lzh695z1szp5cqlsk9h5mmrfnvd-decibels-49.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9mw2p75wcmp158a5c7fhh923r5imm8m3-decibels-49.0
error: Cannot build '/nix/store/g2y3gsrly03ikqxphaw0nq448y270jvv-gnome-shell-49.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2w0lrsx4f8fgpkn0xyp0gaiw0nk3hjnw-gnome-shell-49.2-debug
         /nix/store/52clg02ki4ia60h6b5982387lzaaspf3-gnome-shell-49.2
         /nix/store/7l0nzz190qnylh4jik2n68s9ls7x0i86-gnome-shell-49.2-devdoc
error: Cannot build '/nix/store/kdvk27jsfn1f16jzdr5a37lm7kclg19f-libsecret-0.21.7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/50za5v9dsns3r82pfyaa3achcdm1mwlh-libsecret-0.21.7
         /nix/store/7njyhw6nrwmvwymbl1nzwzq3mki3zph8-libsecret-0.21.7-debug
         /nix/store/gw7vjbpsp6wy2435dsk0apqzyibccmz2-libsecret-0.21.7-dev
         /nix/store/mdlbrpybg4z1klwk6d26wky8i5hylgzd-libsecret-0.21.7-devdoc
error: Cannot build '/nix/store/h9rrmc153z8pjxl3n3nw6g851wjrppfg-ostree-2025.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/crcdnlr4njmy8ms1p4dmwpi153wg578h-ostree-2025.2-dev
         /nix/store/hxcy5lzlyhb4gl509cjahpqycrcb7pii-ostree-2025.2
         /nix/store/jrlngz3p7ahq6qj8vhca4mrvi1qm0jy4-ostree-2025.2-installedTests
         /nix/store/n4sc8vp3bcywhbsbisgq5ckp6129s423-ostree-2025.2-man
error: Cannot build '/nix/store/758nmxanagp6hq5wfkfsk7m8h7wggni9-sushi-46.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0b25i1s047s3cfaf80wsffv95jqbbjnx-sushi-46.0
building '/nix/store/r5rifw17ba5r96g5lngy1z4wpmp8qsip-libadwaita-1.8.1.drv'...
building '/nix/store/l9gbgps6zp6afkiy2610j0p847j4b0d6-libglycin-2.0.7.drv'...
building '/nix/store/fjkdpm914njy1akwzbdc3ywb0czzf2hs-wrap-gapps-hook.drv'...
error: Cannot build '/nix/store/ybym7gvxqavd64np0arjk7r5d1z86sh4-dbus-1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f2jyvg0bsaa1wkibqzs9hpgyi7k65lvz-dbus-1
error: Cannot build '/nix/store/qxqn604cfycfvia92bxnil4ysz7h74m4-gcr-3.41.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h3jx91lr47ax5d6v70lv1n1as5rcmrns-gcr-3.41.2-devdoc
         /nix/store/q7g88ag72nxkck2wr261rjc3gy1wkc7j-gcr-3.41.2
         /nix/store/w9fkg5qb68k863jgayl45kmpxd70vww1-gcr-3.41.2-dev
error: Cannot build '/nix/store/352sg311xc83ibz6g9ashsjajmzi5zv4-gcr-4.4.0.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2p7ip656dkvnqy4lg1pzwfbdmhc25mxw-gcr-4.4.0.1-dev
         /nix/store/45ml8gn2jg5dqp4qs8j1gb9xv6pqsv1b-gcr-4.4.0.1-bin
         /nix/store/kbbgwj9x9lf7hsc153wwlfrfqps6gsz4-gcr-4.4.0.1-devdoc
         /nix/store/zkhj0c7wqbf34r64igl0kp0w09c2q1gn-gcr-4.4.0.1
error: Cannot build '/nix/store/r1jy8yckpxl6yizfii84hywj8dmhpbxp-gnome-browser-connector-42.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0civfaz8cr7c3lpfmcj441z26m86frbj-gnome-browser-connector-42.1
error: Cannot build '/nix/store/rix94gpzcb5049p42n1vv8blmcg50bsx-gnome-gsettings-overrides.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w0fwfyrp07yinqw84hsgycd61arw0m29-gnome-gsettings-overrides
error: Cannot build '/nix/store/q7rc6vgzk6071gg96cqhxhcw3hkr0d3r-gnome-initial-setup-49.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mvwfjna0kwlrnccqqq0xabdnjijjrjp0-gnome-initial-setup-49.0
error: Cannot build '/nix/store/p5wa5n9gp0vabr46dxycpifi9zglkzi1-gnome-session-49.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1mr1akggbgbavncd7wbss0k8smyxfrxp-gnome-session-49.2
         /nix/store/4vi32db8gsjymh7rxmy3xj9z98hpi6m2-gnome-session-49.2-sessions
         /nix/store/w73xgrms5570bcm1m7hz67h0cy5r2kdj-gnome-session-49.2-debug
error: Cannot build '/nix/store/p5wa5n9gp0vabr46dxycpifi9zglkzi1-gnome-session-49.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1mr1akggbgbavncd7wbss0k8smyxfrxp-gnome-session-49.2
         /nix/store/4vi32db8gsjymh7rxmy3xj9z98hpi6m2-gnome-session-49.2-sessions
         /nix/store/w73xgrms5570bcm1m7hz67h0cy5r2kdj-gnome-session-49.2-debug
error: Cannot build '/nix/store/bjbnkm5shrgfpycvm2fkr1ia3pdl7vgb-set-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fg27jn7gjiiq81n8xc6fav3iy3g4jn1z-set-environment
error: Cannot build '/nix/store/jmng1h59x4wlhv65p9j2lks9k555k4n3-system-config-printer-1.5.18.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bvkqkx8ck6jww82l8vkmz4p0164w054a-system-config-printer-1.5.18
error: Cannot build '/nix/store/302g96jiwsrfhv2jmjkchcjkmb1c1dxg-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kpj1zcsa5p7yv9dpsmkzqz6pmrpqq1cf-system-path
error: Cannot build '/nix/store/lr9824c634nyqan9vrbbc1zna1hqll0p-nixos-system-nixos-laptop-25.11.1335.09eb77e94fa2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pkk7adaa391rh91gcb45s73p5kbzy93j-nixos-system-nixos-laptop-25.11.1335.09eb77e94fa2
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link --max-jobs 4' returned non-zero exit status 100.

```
