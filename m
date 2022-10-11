From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spotify: add myself as a macOS maintainer
Date: Tue, 11 Oct 2022 08:34:24 +0000
Message-ID: <195473.patch.3a483aee0ee3@nixpkgs.nixlore.dev>
In-Reply-To: <195473@nixpkgs.nixlore.dev>
References: <195473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195473/commits/3a483aee0ee304e4563dd38af9fa22f1bd0fdb4d
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotify/darwin.nix  | 7 ++++++-
 pkgs/applications/audio/spotify/default.nix | 1 -
 pkgs/applications/audio/spotify/linux.nix   | 6 +++++-
 3 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/spotify/darwin.nix b/pkgs/applications/audio/spotify/darwin.nix
index cf512d252b11..7fcb3aad7167 100644
--- a/pkgs/applications/audio/spotify/darwin.nix
+++ b/pkgs/applications/audio/spotify/darwin.nix
@@ -3,10 +3,11 @@
 , meta
 , fetchurl
 , undmg
+, lib
 }:
 
 stdenv.mkDerivation {
-  inherit pname meta;
+  inherit pname;
 
   version = "1.1.97.962.g24733a46";
 
@@ -29,4 +30,8 @@ stdenv.mkDerivation {
     mkdir -p $out/Applications
     cp -r *.app $out/Applications
   '';
+
+  meta = meta // {
+    maintainers = with lib.maintainers; [ Enzime ];
+  };
 }
diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
index 5e91707576dd..cc12846a93f5 100644
--- a/pkgs/applications/audio/spotify/default.nix
+++ b/pkgs/applications/audio/spotify/default.nix
@@ -8,7 +8,6 @@ let
     description = "Play music from the Spotify music service";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
-    maintainers = with maintainers; [ eelco ftrvxmtrx sheenobu timokau ma27 ];
     platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
   };
 
diff --git a/pkgs/applications/audio/spotify/linux.nix b/pkgs/applications/audio/spotify/linux.nix
index 72e72f8bc2d5..0784bbfe1e16 100644
--- a/pkgs/applications/audio/spotify/linux.nix
+++ b/pkgs/applications/audio/spotify/linux.nix
@@ -71,7 +71,7 @@ let
 in
 
 stdenv.mkDerivation {
-  inherit pname version meta;
+  inherit pname version;
 
   # fetch from snapcraft instead of the debian repository most repos fetch from.
   # That is a bit more cumbersome. But the debian repository only keeps the last
@@ -170,4 +170,8 @@ stdenv.mkDerivation {
 
       runHook postInstall
     '';
+
+  meta = meta // {
+    maintainers = with lib.maintainers; [ eelco ftrvxmtrx sheenobu timokau ma27 ];
+  };
 }
