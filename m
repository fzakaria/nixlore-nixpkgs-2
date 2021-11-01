From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: regression for ozone/wayland
Date: Mon, 01 Nov 2021 16:11:08 +0000
Message-ID: <133331.c956369441@nixpkgs.nixlore.dev>
In-Reply-To: <133331@nixpkgs.nixlore.dev>
References: <133331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133331#issuecomment-956369441
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with 
```diff
diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index 18de4811af7..2f39977d0a7 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -40,6 +40,8 @@
 , udev
 , xorg
 , zlib
+, wayland
+, libGL
 , xdg-utils
 , wrapGAppsHook
 }:
@@ -86,6 +88,8 @@ rpath = lib.makeLibraryPath [
   xdg-utils
   xorg.libxcb
   zlib
+  wayland
+  libGL
 ];
 
 in
```
applied 
`./result/bin/brave --enable-features=UseOzonePlatform --ozone-platform=wayland`
fails with
```
[3676720:3676720:1101/181001.607264:ERROR:gpu_init.cc(453)] Passthrough is not supported, GL is egl, ANGLE is
[3676720:3676720:1101/181001.609188:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
[3676680:3676843:1101/181001.610903:ERROR:object_proxy.cc(642)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[3676680:3676843:1101/181001.611291:ERROR:object_proxy.cc(642)] Failed to call method: org.freedesktop.UPower.GetDisplayDevice: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[3676680:3676843:1101/181001.611646:ERROR:object_proxy.cc(642)] Failed to call method: org.freedesktop.UPower.EnumerateDevices: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[3676680:3676680:1101/181001.612558:ERROR:platform_shared_memory_region_posix.cc(47)] Descriptor access mode (0) differs from expected (2)
[1101/181001.627782:ERROR:process_memory_range.cc(75)] read out of range
/nix/store/jsijii2dfsszpn1hdm8fm2i6g0ax40l7-brave-1.31.87/bin/.brave-wrapped: line 48: 3676680 Trace/breakpoint trap   (core dumped) "$HERE/brave" "$@"
```
