From: "IQubic" <avi.caspe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Sun, 07 Jun 2020 03:46:11 +0000
Message-ID: <89714.patch.16cb4fe39ad2@nixpkgs.nixlore.dev>
In-Reply-To: <89714@nixpkgs.nixlore.dev>
References: <89714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89714/commits/16cb4fe39ad2bd22f32ede817874fee1d21fc86b
X-GitHub-Login: IQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/caster-soundboard/default.nix          | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/caster-soundboard/default.nix b/pkgs/applications/audio/caster-soundboard/default.nix
index 4fd769227221..d20d7528eb93 100644
--- a/pkgs/applications/audio/caster-soundboard/default.nix
+++ b/pkgs/applications/audio/caster-soundboard/default.nix
@@ -2,14 +2,16 @@
 , qmake, qtmultimedia, gst_all_1 }:
 
 mkDerivation {
-  name = "caster-soundboard";
+  pname = "caster-soundboard";
   version = "unstable-2019-9-28";
-  src = fetchFromGitHub {
+
+   src = fetchFromGitHub {
     owner = "JupiterBroadcasting";
     repo = "CasterSoundboard";
     rev = "1a84315b3a3d4bdca1a4b784bd19460637f44438";
     sha256 = "1npjcxw304hv8ihwv13cslbn2rcd6iqnknyqz94rdi496d1kfwv1";
   };
+
   sourceRoot = "source/CasterSoundboard";
 
   buildInputs = [
@@ -27,11 +29,11 @@ mkDerivation {
     ''--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"''
   ];
 
-  meta = {
-    description = "A soundboard for hot-keying and playing back sounds.";
+  meta = with stdenv.lib; {
+    description = "A soundboard for hot-keying and playing back sounds";
     homepage = "https://github.com/JupiterBroadcasting/CasterSoundboard";
-    maintainers = [ stdenv.lib.maintainers.iqubic ];
-    license = stdenv.lib.licenses.lgpl3;
-    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ maintainers.iqubic ];
+    license = licenses.lgpl3;
+    platforms = platforms.linux;
   };
 }
