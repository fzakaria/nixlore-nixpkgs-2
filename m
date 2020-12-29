From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua5_4: add readline support
Date: Tue, 29 Dec 2020 15:27:43 +0000
Message-ID: <107885.patch.18c82358834b@nixpkgs.nixlore.dev>
In-Reply-To: <107885@nixpkgs.nixlore.dev>
References: <107885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107885/commits/18c82358834b6db0130fcd7985b3d34e4171bb3e
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/interpreter.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
index a780e6ba49f1..59354ede1413 100644
--- a/pkgs/development/interpreters/lua-5/interpreter.nix
+++ b/pkgs/development/interpreters/lua-5/interpreter.nix
@@ -15,8 +15,9 @@ let
     lua = self;
     overrides = packageOverrides;
   };
-
-plat = if stdenv.isLinux then "linux"
+luaversion = with sourceVersion; "${major}.${minor}";
+linuxReadlineSuffix = if (lib.versionAtLeast luaversion "5.4") && (readline!=null) then "-readline" else "";
+plat = if stdenv.isLinux then "linux${linuxReadlineSuffix}"
        else if stdenv.isDarwin then "macosx"
        else if stdenv.hostPlatform.isMinGW then "mingw"
        else if stdenv.isFreeBSD then "freebsd"
@@ -27,7 +28,7 @@ plat = if stdenv.isLinux then "linux"
 
 self = stdenv.mkDerivation rec {
   pname = "lua";
-  luaversion = with sourceVersion; "${major}.${minor}";
+  inherit luaversion;
   version = "${luaversion}.${sourceVersion.patch}";
 
   src = fetchurl {
