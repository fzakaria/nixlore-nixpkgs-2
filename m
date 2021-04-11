From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD segfaults on nixos-unstable when spaceNav support is enabled
Date: Sun, 11 Apr 2021 20:15:26 +0000
Message-ID: <115150.c817366036@nixpkgs.nixlore.dev>
In-Reply-To: <115150@nixpkgs.nixlore.dev>
References: <115150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115150#issuecomment-817366036
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is exactly the same trace:
```
Program received signal SIGSEGV, Segmentation fault.
#0  /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/libc.so.6(+0x3c3a0) [0x7ff7130f23a0]
#1  /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/libc.so.6(+0x159398) [0x7ff71320f398]
#2  /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/libc.so.6(+0x695d1) [0x7ff71311f5d1]
#3  /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/libc.so.6(+0x7592e) [0x7ff71312b92e]
#4  /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/libc.so.6(__sprintf_chk+0x99) [0x7ff7131be909]
#5  /nix/store/xk1r32z755gdy19k42ddmkai7il8fghp-libspnav-0.2.3/lib/libspnav.so.0(spnav_open+0x181) [0x7ff7135f17f1]
#6  0x7ff716ace4e2 in Gui::GuiNativeEvent::initSpaceball(QMainWindow*) from /nix/store/ihmhnz38ff04pwabnyg5pabjv77nr0i0-freecad-unstable-2020-12-08/lib/libFreeCADGui.so+0x22
#7  0x7ff716b729ed in Gui::GUIApplicationNativeEventAware::initSpaceball(QMainWindow*) from /nix/store/ihmhnz38ff04pwabnyg5pabjv77nr0i0-freecad-unstable-2020-12-08/lib/libFreeCADGui.so+0xd
#8  0x7ff716adb836 in Gui::Application::runApplication() from /nix/store/ihmhnz38ff04pwabnyg5pabjv77nr0i0-freecad-unstable-2020-12-08/lib/libFreeCADGui.so+0x1586
#9  /etc/profiles/per-user/rien/bin/FreeCAD() [0x404904]
#10  /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/libc.so.6(__libc_start_main+0xed) [0x7ff7130ddded]
#11  /etc/profiles/per-user/rien/bin/FreeCAD() [0x404bfa]
```
