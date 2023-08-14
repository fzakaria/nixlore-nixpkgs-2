From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gst123: sort attributes and remove `with lib;`
Date: Mon, 14 Aug 2023 17:08:34 +0000
Message-ID: <249160.patch.2f103cb1fc9e@nixpkgs.nixlore.dev>
In-Reply-To: <249160@nixpkgs.nixlore.dev>
References: <249160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249160/commits/2f103cb1fc9ed5b1f3751251535318178c9d03ea
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/gst123/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/gst123/default.nix b/pkgs/applications/audio/gst123/default.nix
index f6f4d11ca705..37b343f540b4 100644
--- a/pkgs/applications/audio/gst123/default.nix
+++ b/pkgs/applications/audio/gst123/default.nix
@@ -40,13 +40,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  meta = {
+    broken = stdenv.isDarwin;
     description = "GStreamer based command line media player";
     homepage = "https://space.twc.de/~stefan/gst123.php";
-    license = licenses.lgpl2Plus;
+    license = lib.licenses.lgpl2Plus;
     mainProgram = "gst123";
-    maintainers = with maintainers; [ swesterfeld ];
+    maintainers = with lib.maintainers; [ swesterfeld ];
     inherit (ncurses.meta) platforms;
-    broken = stdenv.isDarwin;
   };
 })
