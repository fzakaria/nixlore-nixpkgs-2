From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] nimPackages.sdl2: 2.0.4 -> 2.0.5
Date: Wed, 02 Aug 2023 14:41:48 +0000
Message-ID: <246800.patch.ae8f2897f7ce@nixpkgs.nixlore.dev>
In-Reply-To: <246800@nixpkgs.nixlore.dev>
References: <246800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246800/commits/ae8f2897f7ce2ce076d670acb346efb40e854287
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/nim-packages/sdl2/default.nix | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/nim-packages/sdl2/default.nix b/pkgs/development/nim-packages/sdl2/default.nix
index 340cd2718ae2..09e274ad0072 100644
--- a/pkgs/development/nim-packages/sdl2/default.nix
+++ b/pkgs/development/nim-packages/sdl2/default.nix
@@ -1,16 +1,20 @@
-{ lib, buildNimPackage, fetchNimble, SDL2 }:
+{ lib, buildNimPackage, fetchFromGitHub, SDL2 }:
 
-buildNimPackage (finalAttrs: {
+buildNimPackage (final: prev: {
   pname = "sdl2";
-  version = "2.0.4";
-  src = fetchNimble {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-Vtcj8goI4zZPQs2TbFoBFlcR5UqDtOldaXSH/+/xULk=";
+  version = "2.0.5";
+  src = fetchFromGitHub {
+    owner = "nim-lang";
+    repo = "sdl2";
+    rev = "v${final.version}";
+    hash = "sha256-oUTUWuBphoR0pBMkcJBVDW+dnnF8KK23F7eW3lOLNO4=";
   };
   propagatedBuildInputs = [ SDL2 ];
-  meta = {
+  meta = final.src.meta // {
     description = "Nim wrapper for SDL 2.x";
-    platforms = lib.platforms.linux; # Problems with Darwin.
+    homepage = "https://github.com/nim-lang/sdl2";
     license = [ lib.licenses.mit ];
+    maintainers = with lib.maintainers; [ ehmry ];
+    badPlatforms = lib.platforms.darwin;
   };
 })
