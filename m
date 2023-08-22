From: "Tom Westerhout" <14264576+twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] arrayfire: remove darwin from the list of supported platforms
Date: Tue, 22 Aug 2023 12:06:06 +0000
Message-ID: <250753.patch.dbe957d77339@nixpkgs.nixlore.dev>
In-Reply-To: <250753@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753/commits/dbe957d77339b155cd406b0f6dd48aaadc879637
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arrayfire/default.nix | 2 +-
 pkgs/development/libraries/forge/default.nix     | 3 +--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
index a75ada8c1eb61..eeafd10b9fafd 100644
--- a/pkgs/development/libraries/arrayfire/default.nix
+++ b/pkgs/development/libraries/arrayfire/default.nix
@@ -225,7 +225,7 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.bsd3;
     homepage = "https://arrayfire.com/";
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.linux;
     maintainers = with maintainers; [ chessai twesterhout ];
   };
 }
diff --git a/pkgs/development/libraries/forge/default.nix b/pkgs/development/libraries/forge/default.nix
index c5fe5dcc9af10..6e576545c970e 100644
--- a/pkgs/development/libraries/forge/default.nix
+++ b/pkgs/development/libraries/forge/default.nix
@@ -69,7 +69,6 @@ stdenv.mkDerivation rec {
     libGLU
     opencl-clhpp
     SDL2
-  ] ++ lib.optionals (!stdenv.isDarwin) [
     mesa
   ];
 
@@ -82,7 +81,7 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.bsd3;
     homepage = "https://arrayfire.com/";
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.linux;
     maintainers = with maintainers; [ chessai twesterhout ];
   };
 }
