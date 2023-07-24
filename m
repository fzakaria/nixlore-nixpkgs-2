From: "thorstenweber83" <thorstenweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: super-slicer segmentation fault on startup
Date: Mon, 24 Jul 2023 22:41:42 +0000
Message-ID: <245255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245255
X-GitHub-Login: thorstenweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
super-slicer and super-slicer-latest both crash with segmentation fault after prusa-slicer has been updated in 0e724ac89f3dbf6ed31d647290a371b44a85e5ad
I suspect that it is caused by updating to wxGTK32 there.

### Steps To Reproduce
```
$ superslicer
00:27:14: Debug: Adding duplicate image handler for 'JPEG file'
Segmentation fault (core dumped)
```
### Expected behavior
super-slicer should not crash

### Additional context
This gdb stack trace led me to https://github.com/prusa3d/PrusaSlicer/issues/8299 where wxGTK version was also the issue.
```
GNU gdb (GDB) 13.2
Copyright (C) 2023 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from superslicer...
Reading symbols from /nix/store/asa09dljx3ivbsw52y5xy94zgjh46asl-super-slicer-2.4.58.3-debug/lib/debug/.build-id/1d/fcb0d48b4496f9c3dc8a92c8c650b7c3f48651.debug...
(No debugging symbols found in /nix/store/asa09dljx3ivbsw52y5xy94zgjh46asl-super-slicer-2.4.58.3-debug/lib/debug/.build-id/1d/fcb0d48b4496f9c3dc8a92c8c650b7c3f48651.debug)
(gdb) r
Starting program: /nix/store/lyzh0sca9nd6fxi511b8bq2s8a7vlv78-super-slicer-2.4.58.3/bin/superslicer
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/ayg065nw0xi1zsyi8glfh5pn4sfqd8xg-glibc-2.37-8/lib/libthread_db.so.1".
process 146659 is executing new program: /nix/store/lyzh0sca9nd6fxi511b8bq2s8a7vlv78-super-slicer-2.4.58.3/bin/.superslicer-wrapped
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/ayg065nw0xi1zsyi8glfh5pn4sfqd8xg-glibc-2.37-8/lib/libthread_db.so.1".
[2023-07-25 00:07:15.103567] [0x00007fffedb96b80] [trace]   Initializing StaticPrintConfigs
[New Thread 0x7fffed8156c0 (LWP 146703)]
[New Thread 0x7fffed0146c0 (LWP 146704)]
[New Thread 0x7fffec8136c0 (LWP 146705)]

Thread 1 "slic3r_main" received signal SIGSEGV, Segmentation fault.
0x00007ffff7ef5ca3 in std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> >::_M_assign(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&) ()
   from /nix/store/wrj1i7vfrw4997dzxsx8ky1z47xmnzp4-gcc-12.3.0-lib/lib/libstdc++.so.6
(gdb) bt
#0  0x00007ffff7ef5ca3 in std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> >::_M_assign(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&) ()
   from /nix/store/wrj1i7vfrw4997dzxsx8ky1z47xmnzp4-gcc-12.3.0-lib/lib/libstdc++.so.6
#1  0x00007ffff3ae6bb6 in wxTranslations::SetLanguage(wxLanguage) ()
   from /nix/store/175w3d04qarcvr65kc6vw3kzh9l61rk3-wxwidgets-prusa3d-patched-3.2.0/lib/libwx_baseu-3.2.so.0
#2  0x0000000000d67481 in Slic3r::GUI::GUI_App::load_language (this=this@entry=0x1c72db0, language=..., initial=initial@entry=true)
    at /build/source/src/slic3r/GUI/GUI_App.cpp:2288
#3  0x0000000000d6901f in Slic3r::GUI::GUI_App::on_init_inner (this=0x1c72db0) at /build/source/src/slic3r/GUI/GUI_App.cpp:1125
#4  0x0000000000d6bb26 in Slic3r::GUI::GUI_App::OnInit (this=<optimized out>) at /build/source/src/slic3r/GUI/GUI_App.cpp:1067
#5  0x00007ffff3a9930a in wxEntry(int&, wchar_t**) ()
   from /nix/store/175w3d04qarcvr65kc6vw3kzh9l61rk3-wxwidgets-prusa3d-patched-3.2.0/lib/libwx_baseu-3.2.so.0
#6  0x0000000000d5047e in Slic3r::GUI::GUI_Run (params=...) at /build/source/src/slic3r/GUI/GUI_Init.cpp:80
#7  0x00000000006a2602 in Slic3r::CLI::run (this=this@entry=0x7fffffffae00, argc=<optimized out>, argv=<optimized out>)
    at /build/source/src/PrusaSlicer.cpp:625
#8  0x000000000067221d in main (argc=<optimized out>, argv=<optimized out>) at /build/source/src/PrusaSlicer.cpp:834
(gdb)
```
### Notify maintainers
@Moredread @cab404

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.12, NixOS, 23.11 (Tapir), 23.11.20230718.684c17c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `""`
 - channels(thorsten): `""`
 - nixpkgs: `/nix/store/2z4fvx93m17wbvri67fw0j5y1vs0fcyn-210f1wyfbyg648j1sqvxcwa29nj61db5-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245255
