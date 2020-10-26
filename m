From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pulseaudio: 13.0 -> 13.99.2
Date: Mon, 26 Oct 2020 19:55:14 +0000
Message-ID: <101787.patch.6965904d1bfa@nixpkgs.nixlore.dev>
In-Reply-To: <101787@nixpkgs.nixlore.dev>
References: <101787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101787/commits/6965904d1bfa63d6026f34b38f199a526e94f819
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...dd-option-for-installation-sysconfdir.patch | 18 ++++++++++--------
 pkgs/servers/pulseaudio/default.nix            |  7 ++++---
 2 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/pulseaudio/add-option-for-installation-sysconfdir.patch b/pkgs/servers/pulseaudio/add-option-for-installation-sysconfdir.patch
index cfb6642ae004..dd4de7321e95 100644
--- a/pkgs/servers/pulseaudio/add-option-for-installation-sysconfdir.patch
+++ b/pkgs/servers/pulseaudio/add-option-for-installation-sysconfdir.patch
@@ -1,8 +1,9 @@
+
 diff --git a/meson.build b/meson.build
-index 45df103f0..d3e246dba 100644
+index 86af7243e..e2d48ab94 100644
 --- a/meson.build
 +++ b/meson.build
-@@ -65,12 +65,22 @@ datadir = join_paths(prefix, get_option('datadir'))
+@@ -65,6 +65,11 @@ datadir = join_paths(prefix, get_option('datadir'))
  localedir = join_paths(prefix, get_option('localedir'))
  localstatedir = join_paths(prefix, get_option('localstatedir'))
  sysconfdir = join_paths(prefix, get_option('sysconfdir'))
@@ -12,8 +13,9 @@ index 45df103f0..d3e246dba 100644
 +  sysconfdir_install = sysconfdir
 +endif
  privlibdir = join_paths(libdir, 'pulseaudio')
- alsadatadir = join_paths(datadir, 'pulseaudio', 'alsa-mixer')
  
+ alsadatadir = get_option('alsadatadir')
+@@ -75,6 +80,11 @@ endif
  pkgconfigdir = join_paths(libdir, 'pkgconfig')
  pulselibexecdir = join_paths(libexecdir, 'pulse')
  pulsesysconfdir = join_paths(sysconfdir, 'pulse')
@@ -26,13 +28,13 @@ index 45df103f0..d3e246dba 100644
  modlibexecdir = get_option('modlibexecdir')
  if modlibexecdir == ''
 diff --git a/meson_options.txt b/meson_options.txt
-index 766877319..01268d6ae 100644
+index 824f24e08..59a2b57ab 100644
 --- a/meson_options.txt
 +++ b/meson_options.txt
-@@ -60,6 +60,9 @@ option('bashcompletiondir',
+@@ -66,6 +66,9 @@ option('bashcompletiondir',
  option('zshcompletiondir',
         type : 'string',
-        description : 'Zsh completions directory')
+        description : 'Directory for zsh completion scripts ["no" disables]')
 +option('sysconfdir_install',
 +       type: 'string', value: '',
 +       description: 'sysconfdir to use during installation')
@@ -40,7 +42,7 @@ index 766877319..01268d6ae 100644
  # Optional features
  
 diff --git a/src/daemon/meson.build b/src/daemon/meson.build
-index 9bc3bf18e..4cc28e2d7 100644
+index 9c9f807e7..425cecb46 100644
 --- a/src/daemon/meson.build
 +++ b/src/daemon/meson.build
 @@ -53,7 +53,7 @@ if x11_dep.found()
@@ -86,7 +88,7 @@ index 9bc3bf18e..4cc28e2d7 100644
  endif
  
 diff --git a/src/pulse/meson.build b/src/pulse/meson.build
-index 00c686772..1765136a1 100644
+index aaebff53e..05a29a0d0 100644
 --- a/src/pulse/meson.build
 +++ b/src/pulse/meson.build
 @@ -130,5 +130,5 @@ client_conf_file = configure_file(
diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index 13db45549e81..58ff2cc70a7a 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -32,6 +32,7 @@
 , orc
 , check
 , gettext
+, gst_all_1
 
 , x11Support ? false
 
@@ -56,13 +57,13 @@
 
 stdenv.mkDerivation rec {
   pname = "${if libOnly then "lib" else ""}pulseaudio";
-  version = "13.0";
+  version = "13.99.2";
 
   outputs = [ "out" "dev" ];
 
   src = fetchurl {
     url = "https://freedesktop.org/software/pulseaudio/releases/pulseaudio-${version}.tar.xz";
-    sha256 = "0mw0ybrqj7hvf8lqs5gjzip464hfnixw453lr0mqzlng3b5266wn";
+    sha256 = "0kik95qjyqsajawyxgz8khc3n4lshaiddi4ywqn9a325r7vc98rq";
   };
 
   patches = [
@@ -120,7 +121,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional jackaudioSupport libjack2
     ++ lib.optional remoteControlSupport lirc
     ++ lib.optional zeroconfSupport avahi
-    ++ [ webrtc-audio-processing ]
+    ++ [ webrtc-audio-processing gst_all_1.gst-plugins-base ]
   );
 
   mesonFlags = [
