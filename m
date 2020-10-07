From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] gamehub: addedwrapGAppsHook dependency
Date: Wed, 07 Oct 2020 14:03:52 +0000
Message-ID: <99957.patch.8554d318ca95@nixpkgs.nixlore.dev>
In-Reply-To: <99957@nixpkgs.nixlore.dev>
References: <99957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99957/commits/8554d318ca9563c35e2eb04dd76ad2f31a0a9e2b
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gamehub/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
index 0abcf97af811..6a2cebc7bc83 100644
--- a/pkgs/games/gamehub/default.nix
+++ b/pkgs/games/gamehub/default.nix
@@ -1,6 +1,6 @@
 { stdenv ,fetchFromGitHub ,
   meson ,ninja ,vala ,pkg-config ,desktop-file-utils ,
-  glib ,gtk3 ,libgee ,libsoup ,json-glib ,sqlite ,webkitgtk ,libmanette ,libXtst
+  glib ,gtk3 ,libgee ,libsoup ,json-glib ,sqlite ,webkitgtk ,libmanette ,libXtst ,wrapGAppsHook
 }:
 stdenv.mkDerivation rec {
   pname = "GameHub";
@@ -12,11 +12,12 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-QcpqGydNkmAPrPxp/52+D6MS1I7k+CKHxr3/tpCukP8=";
   };
   nativeBuildInputs = [
-    meson ninja vala pkg-config desktop-file-utils
+    meson ninja vala pkg-config
+    desktop-file-utils wrapGAppsHook
 
   ];
   propagatedBuildInputs = [
     glib gtk3 libgee libsoup
     json-glib sqlite webkitgtk libmanette libXtst
   ];
-}
\ No newline at end of file
+}
