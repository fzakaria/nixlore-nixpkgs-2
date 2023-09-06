From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] odpic: nixpkgs-fmt
Date: Wed, 06 Sep 2023 18:32:08 +0000
Message-ID: <253679.patch.bfad3f0d2c0d@nixpkgs.nixlore.dev>
In-Reply-To: <253679@nixpkgs.nixlore.dev>
References: <253679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253679/commits/bfad3f0d2c0dde2a2a67ef8a99a60861b16375fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/odpic/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/odpic/default.nix b/pkgs/development/libraries/odpic/default.nix
index 688caea44066..ccfe2b32a722 100644
--- a/pkgs/development/libraries/odpic/default.nix
+++ b/pkgs/development/libraries/odpic/default.nix
@@ -4,7 +4,8 @@ let
   version = "5.0.0";
   libPath = lib.makeLibraryPath [ oracle-instantclient.lib ];
 
-in stdenv.mkDerivation {
+in
+stdenv.mkDerivation {
   inherit version;
 
   pname = "odpic";
@@ -22,7 +23,7 @@ in stdenv.mkDerivation {
     ++ lib.optionals stdenv.isLinux [ libaio ];
 
   dontPatchELF = true;
-  makeFlags = [ "PREFIX=$(out)" "CC=${stdenv.cc.targetPrefix}cc" "LD=${stdenv.cc.targetPrefix}cc"];
+  makeFlags = [ "PREFIX=$(out)" "CC=${stdenv.cc.targetPrefix}cc" "LD=${stdenv.cc.targetPrefix}cc" ];
 
   postFixup = ''
     ${lib.optionalString (stdenv.isLinux) ''
@@ -31,7 +32,7 @@ in stdenv.mkDerivation {
     ${lib.optionalString (stdenv.isDarwin) ''
       install_name_tool -add_rpath "${libPath}" $out/lib/libodpic${stdenv.hostPlatform.extensions.sharedLibrary}
     ''}
-    '';
+  '';
 
   meta = with lib; {
     description = "Oracle ODPI-C library";
@@ -39,6 +40,6 @@ in stdenv.mkDerivation {
     maintainers = with maintainers; [ mkazulak flokli ];
     license = licenses.asl20;
     platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
-    hydraPlatforms = [];
+    hydraPlatforms = [ ];
   };
 }
