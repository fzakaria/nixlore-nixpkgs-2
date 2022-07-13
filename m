From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] pulseaudio: 14.2 -> 15.0, switch to meson, enable tests
Date: Wed, 13 Jul 2022 07:11:27 +0000
Message-ID: <160097.c1182850292@nixpkgs.nixlore.dev>
In-Reply-To: <160097@nixpkgs.nixlore.dev>
References: <160097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160097#issuecomment-1182850292
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken `nixosTests.pulseaudio.system`.

Relevant test output
```
machine # [   39.256906] pulseaudio[666]: W: [pulseaudio] protocol-native.c: Failed to get GID of group 'pulse-access'
machine # [   39.258581] pulseaudio[666]: W: [pulseaudio] protocol-native.c: Failed to check group membership.
machine # [   39.260370] pulseaudio[666]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
machine # [   39.297296] pulseaudio[666]: W: [pulseaudio] protocol-native.c: Failed to get GID of group 'pulse-access'[   39.435057] show_signal: 179 callbacks suppressed
machine # [   39.435060] traps: play[980] trap divide error ip:7f5daf94ad62 sp:7fff4e472320 error:0 in libsox.so.3.0.0[7f5daf8fb000+5c000]
machine #
machine # [   39.305518] pulseaudio[666]: W: [pulseaudio] protocol-native.c: Failed to check group membership.
machine # [   39.306842] pulseaudio[666]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
machine # [   39.338281] systemd[1]: Created slice Slice /system/systemd-coredump.
machine # [   39.342494] systemd[1]: Started Process Core Dump (PID 983/UID 0).
machine # [   40.729867] systemd-coredump[984]: Process 980 (play) of user 1000 dumped core.
machine #
machine # Module linux-vdso.so.1 with build-id 021651984b7e1b62102271673f5684b27418a057
machine # Module libasound_module_pcm_pulse.so without build-id.
machine # Module libgpg-error.so.0 without build-id.
machine # Module libgcrypt.so.20 without build-id.
machine # Module libcap.so.2 without build-id.
machine # Module liblz4.so.1 without build-id.
machine # Module libzstd.so.1 without build-id.
machine # Module liblzma.so.5 without build-id.
machine # Module libsystemd.so.0 without build-id.
machine # Module libmvec.so.1 with build-id eeb41bc5b50af066d2be0243100f64648ffd4887
machine # Module libdbus-1.so.3 without build-id.
machine # Module libpulsecommon-14.2.so without build-id.
machine # Module libopus.so.0 without build-id.
machine # Module librt.so.1 with build-id 51c0f6ff54b0e8121f76346a67a3fdfce0943fc3
machine # Module libpthread.so.0 with build-id 467b16ffbfef8c473bbf8bc2b43eb8dc42d35959
machine # Module libdl.so.2 with build-id f4fb7b1b63c77b703e0ff068a8b01a81c71a946a
machine # Module ld-linux-x86-64.so.2 with build-id bf80c0673d094f072746d6faab804c039c2026e0
machine # Module libgomp.so.1 without build-id.
machine # Module libsndfile.so.1 without build-id.
machine # Module libwavpack.so.1 without build-id.
machine # Module libvorbisfile.so.3 without build-id.
machine # Module libvorbisenc.so.2 without build-id.
machine # Module libvorbis.so.0 without build-id.
machine # Module libogg.so.0 without build-id.
machine # Module libpulse-simple.so.0 without build-id.
machine # Module libpulse.so.0 without build-id.
machine # Module libopusfile.so.0 without build-id.
machine # Module libmad.so.0 without build-id.
machine # Module libFLAC.so.8 without build-id.
machine # Module libao.so.4 without build-id.
machine # Module libasound.so.2 without build-id.
machine # Module libltdl.so.7 without build-id.
machine # Module libz.so without build-id.
machine # Module libpng16.so.16 without build-id.
machine # Module libc.so.6 with build-id 1cb4efb2ed2bb19e0266873a435ff282262e0070
machine # Module libm.so.6 with build-id cefbee644d37b956987a08afc6310ec002126e52
machine # Module libsox.so.3 without build-id.
machine # Module sox without build-id.
machine # Stack trace of thread 980:
machine # #0  0x00007f5daf94ad62 startwrite (libsox.so.3 + 0x60d62)
machine # #1  0x000000000040981c try_device (sox + 0x981c)
machine # #2  0x00000000004099ac set_default_device (sox + 0x99ac)
machine # #3  0x000000000040b5dc parse_options_and_filenames (sox + 0xb5dc)
machine # #4  0x000000000040386c main (sox + 0x386c)
machine # #5  0x00007f5daf63f1d7 __libc_start_call_main (libc.so.6 + 0x2d1d7)
machine # #6  0x00007f5daf63f297 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2d297)
machine # #7  0x0000000000406481 _start (sox + 0x6481)
machine # ELF object binary architecture: AMD x86-64
```
It looks like it was caused by the switch to Meson rather than by the update, as I'm able to reproduce it with this patch, which just (hackily) switches PulseAudio 14.2 (in the commit before this was merged) to use Meson:
```diff
diff --git i/pkgs/servers/pulseaudio/default.nix w/pkgs/servers/pulseaudio/default.nix
index 664d9ef9f75..3f5727c238a 100644
--- i/pkgs/servers/pulseaudio/default.nix
+++ w/pkgs/servers/pulseaudio/default.nix
@@ -1,9 +1,12 @@
-{ lib, stdenv, fetchurl, pkg-config, autoreconfHook
+{ lib, stdenv, fetchurl, fetchpatch, pkg-config
 , libsndfile, libtool, makeWrapper, perlPackages
 , xorg, libcap, alsa-lib, glib, dconf
 , avahi, libjack2, libasyncns, lirc, dbus
 , sbc, bluez5, udev, openssl, fftwFloat
 , soxr, speexdsp, systemd, webrtc-audio-processing
+, check, meson, ninja, m4
+
+, doxygen
 
 , x11Support ? false
 
@@ -40,14 +43,14 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
-  nativeBuildInputs = [ pkg-config autoreconfHook makeWrapper perlPackages.perl perlPackages.XMLParser ]
+  nativeBuildInputs = [ pkg-config meson ninja makeWrapper perlPackages.perl perlPackages.XMLParser m4 doxygen ]
     ++ lib.optionals stdenv.isLinux [ glib ];
 
   propagatedBuildInputs =
     lib.optionals stdenv.isLinux [ libcap ];
 
   buildInputs =
-    [ libtool libsndfile soxr speexdsp fftwFloat ]
+    [ libtool libsndfile soxr speexdsp fftwFloat check ]
     ++ lib.optionals stdenv.isLinux [ glib dbus ]
     ++ lib.optionals stdenv.isDarwin [ AudioUnit Cocoa CoreServices ]
     ++ lib.optionals (!libOnly) (
@@ -99,6 +102,37 @@ stdenv.mkDerivation rec {
     ++ lib.optional (stdenv.isLinux && useSystemd) "--with-systemduserunitdir=${placeholder "out"}/lib/systemd/user"
     ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "--disable-gsettings";
 
+  mesonFlags = [
+    "-Dalsa=${if !libOnly then "enabled" else "disabled"}"
+    "-Dasyncns=${if !libOnly then "enabled" else "disabled"}"
+    "-Davahi=${if zeroconfSupport then "enabled" else "disabled"}"
+    "-Dbluez5=${if !libOnly then "true" else "false"}"
+    "-Ddatabase=simple"
+    # gsettings does not support cross-compilation
+    "-Dgsettings=${if stdenv.buildPlatform == stdenv.hostPlatform then "enabled" else "disabled"}"
+    "-Dgstreamer=disabled"
+    "-Dgtk=disabled"
+    "-Djack=${if jackaudioSupport && !libOnly then "enabled" else "disabled"}"
+    "-Dlirc=${if remoteControlSupport then "enabled" else "disabled"}"
+    "-Dopenssl=${if airtunesSupport then "enabled" else "disabled"}"
+    "-Dorc=disabled"
+    "-Dsystemd=${if useSystemd && !libOnly then "enabled" else "disabled"}"
+    "-Dudev=${if !libOnly then "enabled" else "disabled"}"
+    "-Dwebrtc-aec=${if !libOnly then "enabled" else "disabled"}"
+    "-Dx11=${if x11Support then "enabled" else "disabled"}"
+
+    "-Dlocalstatedir=/var"
+    "-Dsysconfdir=${placeholder "out"}/etc"
+    "-Dudevrulesdir=${placeholder "out"}/lib/udev/rules.d"
+  ]
+    ++ lib.optional (stdenv.isLinux && useSystemd) "-Dsystemduserunitdir=${placeholder "out"}/lib/systemd/user"
+    ;
+
+  doCheck = true;
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
   enableParallelBuilding = true;
 
   installFlags =
@@ -108,7 +142,6 @@ stdenv.mkDerivation rec {
 
   postInstall = lib.optionalString libOnly ''
     rm -rf $out/{bin,share,etc,lib/{pulse-*,systemd}}
-    sed 's|-lltdl|-L${libtool.lib}/lib -lltdl|' -i $out/lib/pulseaudio/libpulsecore-${version}.la
   ''
     + ''
     moveToOutput lib/cmake "$dev"
```
