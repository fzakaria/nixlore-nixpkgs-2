From: "tage64" <tajo9185@student.uu.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add espeak-ng support to brltty.
Date: Sat, 28 Aug 2021 17:11:57 +0000
Message-ID: <136046.patch.8947899aaf93@nixpkgs.nixlore.dev>
In-Reply-To: <136046@nixpkgs.nixlore.dev>
References: <136046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136046/commits/8947899aaf93ff20042994f7fda90357b1a400ab
X-GitHub-Login: tage64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/brltty/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/brltty/default.nix b/pkgs/tools/misc/brltty/default.nix
index fef13a893728..880e5aeceefa 100644
--- a/pkgs/tools/misc/brltty/default.nix
+++ b/pkgs/tools/misc/brltty/default.nix
@@ -2,6 +2,7 @@
 , tcl, acl, kmod, coreutils, shadow, util-linux, udev
 , alsaSupport ? stdenv.isLinux, alsa-lib
 , systemdSupport ? stdenv.isLinux, systemd
+, espeak-ngSupport ? true, espeak-ng
 }:
 
 stdenv.mkDerivation rec {
@@ -13,10 +14,12 @@ stdenv.mkDerivation rec {
     sha256 = "14psxwlvgyi2fj1zh8rfykyjcjaya8xa7yg574bxd8y8n49n8hvb";
   };
 
-  nativeBuildInputs = [ pkg-config python3.pkgs.cython tcl ];
-  buildInputs = [ bluez ]
+  nativeBuildInputs = [ pkg-config python3.pkgs.cython tcl ]
+    ++ lib.optional espeak-ngSupport espeak-ng;
+  buildInputs = [ bluez espeak-ng ]
     ++ lib.optional alsaSupport alsa-lib
-    ++ lib.optional systemdSupport systemd;
+    ++ lib.optional systemdSupport systemd
+    ++ lib.optional espeak-ngSupport espeak-ng;
 
   meta = {
     description = "Access software for a blind person using a braille display";
@@ -46,7 +49,10 @@ stdenv.mkDerivation rec {
     "--with-writable-directory=/run/brltty"
     "--with-updatable-directory=/var/lib/brltty"
     "--with-api-socket-path=/var/lib/BrlAPI"
-  ];
+  ] ++ lib.optional espeak-ngSupport [
+      "--with-espeak_ng=$espeak-ng"
+      "--with-speech-driver=en"
+    ];
   installFlags = [ "install-systemd" "install-udev" "install-polkit" ];
 
   preConfigure = ''
