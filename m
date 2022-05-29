From: "Jens Egholm" <jensegholm@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bumped chrysalis to 0.9.5
Date: Sun, 29 May 2022 14:14:49 +0000
Message-ID: <175300.patch.49a2f1cef3fd@nixpkgs.nixlore.dev>
In-Reply-To: <175300@nixpkgs.nixlore.dev>
References: <175300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175300/commits/49a2f1cef3fdd20126b814b0027a6113ea78b283
X-GitHub-Login: Jegp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/chrysalis/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/chrysalis/default.nix b/pkgs/applications/misc/chrysalis/default.nix
index 8c455a725cc1..2738bc65a696 100644
--- a/pkgs/applications/misc/chrysalis/default.nix
+++ b/pkgs/applications/misc/chrysalis/default.nix
@@ -2,16 +2,14 @@
 
 let
   pname = "chrysalis";
-  version = "0.9.4";
-in appimageTools.wrapAppImage rec {
+  version = "0.9.5";
+in
+appimageTools.wrapAppImage rec {
   name = "${pname}-${version}-binary";
 
-  src = appimageTools.extract {
-    inherit name;
-    src = fetchurl {
-      url = "https://github.com/keyboardio/${pname}/releases/download/v${version}/${pname}-${version}.AppImage";
-      sha256 = "sha256-DAJGS1vKOOLMRgMczAiEfrT9awRNjz9r/MEr4ZFc3Bo=";
-    };
+  src = fetchurl {
+    url = "https://github.com/keyboardio/${pname}/releases/download/v${version}/${pname}-${version}.AppImage";
+    sha256 = "35d3a740a5fb4583156d13117416329b68b8465142d11e432edd31073de34d0b";
   };
 
   multiPkgs = null;
@@ -39,4 +37,6 @@ in appimageTools.wrapAppImage rec {
     maintainers = with maintainers; [ aw ];
     platforms = [ "x86_64-linux" ];
   };
+
+
 }
