From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 27 Sep 2023 10:21:33 +0000
Message-ID: <257628.patch.53405816371a@nixpkgs.nixlore.dev>
In-Reply-To: <257628@nixpkgs.nixlore.dev>
References: <257628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257628/commits/53405816371ac6af741598ba40b16571cf052d06
X-GitHub-Login: MadMcCrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/hashlink/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/hashlink/default.nix b/pkgs/development/interpreters/hashlink/default.nix
index 0b2fa39c96af..cde663738f52 100644
--- a/pkgs/development/interpreters/hashlink/default.nix
+++ b/pkgs/development/interpreters/hashlink/default.nix
@@ -46,15 +46,13 @@ stdenv.mkDerivation rec {
 
   # append default installPhase with library install for haxe
   postInstall = let
-    haxelibPath =
-      "$out/lib/haxe/hashlink/${lib.replaceStrings [ "." ] [ "," ] version}";
+    haxelibPath = "$out/lib/haxe/hashlink/${lib.replaceStrings [ "." ] [ "," ] version}";
   in ''
     mkdir -p "${haxelibPath}"
     echo -n "${version}" > "${haxelibPath}/../.current"
     cp -r other/haxelib/* "${haxelibPath}"
   '';
 
-
   postFixup = lib.optionalString stdenv.isDarwin ''
     install_name_tool -change libhl.dylib $out/lib/libhl.dylib $out/bin/hl
   '';
