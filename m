From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jack-example-tools: add darwin support
Date: Fri, 08 Sep 2023 13:47:41 +0000
Message-ID: <254039.patch.db76ee42c288@nixpkgs.nixlore.dev>
In-Reply-To: <254039@nixpkgs.nixlore.dev>
References: <254039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254039/commits/db76ee42c288dcc534d9ab1b6865b6d0a585c33d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/jackaudio/tools.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/jackaudio/tools.nix b/pkgs/misc/jackaudio/tools.nix
index 1e3a74e6f6ee..ac14d1528ce4 100644
--- a/pkgs/misc/jackaudio/tools.nix
+++ b/pkgs/misc/jackaudio/tools.nix
@@ -15,6 +15,8 @@
 , readline
 , zita-alsa-pcmi
 , zita-resampler
+
+, enableAlsa ? stdenv.isLinux
 }:
 
 stdenv.mkDerivation (final: {
@@ -28,21 +30,27 @@ stdenv.mkDerivation (final: {
     hash = "sha256-5jmynNxwNVLxEZ1MaqQUG6kRwipDkjhrdDCbZHtmAHk=";
   };
 
+  postPatch = ''
+    patchShebangs scripts
+  '';
+
   nativeBuildInputs = [ pkg-config meson ninja ];
   buildInputs = [
     jack
-    alsa-lib
     libopus
     libsamplerate
     libsndfile
     readline
+  ] ++ lib.optionals enableAlsa [
+    alsa-lib
     zita-alsa-pcmi
     zita-resampler
   ];
 
-  postPatch = ''
-    patchShebangs scripts
-  '';
+  mesonFlags = [
+    (lib.mesonEnable "alsa_in_out" enableAlsa)
+    (lib.mesonEnable "zalsa" enableAlsa)
+  ];
 
   # no tests defined, but prepare for some in the future.
   doCheck = true;
@@ -52,7 +60,6 @@ stdenv.mkDerivation (final: {
     homepage = "https://jackaudio.org";
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
-    broken = stdenv.isDarwin;
     maintainers = with maintainers; [ pennae ];
   };
 })
