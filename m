From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Apply suggestions from code review
Date: Wed, 07 Oct 2020 14:03:56 +0000
Message-ID: <99957.patch.395642a3c42c@nixpkgs.nixlore.dev>
In-Reply-To: <99957@nixpkgs.nixlore.dev>
References: <99957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99957/commits/395642a3c42cceb551649435a6ffea172fc2b1d6
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gamehub/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
index 48c3fd65ec32..0dbeafe4f788 100644
--- a/pkgs/games/gamehub/default.nix
+++ b/pkgs/games/gamehub/default.nix
@@ -17,15 +17,18 @@
 , libXtst
 , wrapGAppsHook
 }:
+
 stdenv.mkDerivation rec {
   pname = "GameHub";
   version = "0.16.0-1";
+
   src = fetchFromGitHub {
     owner = "tkashkin";
     repo = pname;
     rev = "${version}-master";
     sha256 = "sha256-QcpqGydNkmAPrPxp/52+D6MS1I7k+CKHxr3/tpCukP8=";
   };
+
   nativeBuildInputs = [
     meson
     ninja
@@ -46,11 +49,12 @@ stdenv.mkDerivation rec {
     libmanette
     libXtst
   ];
-  meta = with lib;{
+
+  meta = with lib; {
     description = "All your games in one place";
     homepage = "https://tkashkin.tk/projects/gamehub/";
-    mantainers = with mantainers;[ pasqui23 ];
-    license = with licenses;[ gpl3Only ];
-    platforms = with platforms;[ linux ];
+    mantainers = with mantainers; [ pasqui23 ];
+    license = with licenses; [ gpl3Only ];
+    platforms = with platforms; [ linux ];
   };
 }
