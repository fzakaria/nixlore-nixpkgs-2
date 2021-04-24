From: "Andrey Kuznetsov" <fear@loathing.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sumneko-lua-language-server: darwin support
Date: Sat, 24 Apr 2021 13:15:44 +0000
Message-ID: <120527.patch.81295bde239a@nixpkgs.nixlore.dev>
In-Reply-To: <120527@nixpkgs.nixlore.dev>
References: <120527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120527/commits/81295bde239a8b15da436f534ad413284da728cb
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sumneko-lua-language-server/default.nix    | 18 +++++++++++++++---
 pkgs/top-level/all-packages.nix                |  4 +++-
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/sumneko-lua-language-server/default.nix b/pkgs/development/tools/sumneko-lua-language-server/default.nix
index 95c10ad7d26c..38f02d1109f3 100644
--- a/pkgs/development/tools/sumneko-lua-language-server/default.nix
+++ b/pkgs/development/tools/sumneko-lua-language-server/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, ninja, makeWrapper }:
+{ lib, stdenv, fetchFromGitHub, ninja, makeWrapper, CoreServices, CoreFoundation }:
 
 stdenv.mkDerivation rec {
   pname = "sumneko-lua-language-server";
@@ -17,12 +17,24 @@ stdenv.mkDerivation rec {
     makeWrapper
   ];
 
+  buildInputs = lib.optional stdenv.isDarwin [ CoreServices CoreFoundation ];
+
   preBuild = ''
+    substituteInPlace 3rd/luamake/ninja/macos.ninja \
+      --replace "-mmacosx-version-min=10.13" "-mmacosx-version-min=10.15" \
+      --replace "command = gcc" "command = $CC" \
+      --replace "command = g++" "command = $CXX"
+
     cd 3rd/luamake
   '';
 
   ninjaFlags = [
-    "-fninja/linux.ninja"
+    (
+      if stdenv.isDarwin then
+        "-fninja/macos.ninja"
+      else
+        "-fninja/lunux.ninja"
+    )
   ];
 
   postBuild = ''
@@ -51,6 +63,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/sumneko/lua-language-server";
     license = licenses.mit;
     maintainers = with maintainers; [ mjlbach ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 76c68e6b3952..b6b493e3e966 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30482,7 +30482,9 @@ in
 
   sqsh = callPackage ../development/tools/sqsh { };
 
-  sumneko-lua-language-server = callPackage ../development/tools/sumneko-lua-language-server { };
+  sumneko-lua-language-server = callPackage ../development/tools/sumneko-lua-language-server {
+    inherit (darwin.apple_sdk.frameworks) CoreServices CoreFoundation;
+  };
 
   go-swag = callPackage ../development/tools/go-swag { };
 
