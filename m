From: "Michael Vogel" <michael.vogel@cts.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] refactor(msodbcsql17) Mark as dontBuild on darwin
Date: Fri, 21 Jul 2023 10:25:02 +0000
Message-ID: <244648.patch.2df48a4dc697@nixpkgs.nixlore.dev>
In-Reply-To: <244648@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648/commits/2df48a4dc697ad01a92799e91fddfaba0b504f40
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't have any sources in the package and only requires
extraction+fixup
---
 pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix b/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
index 177bedbfa122..6fb2485790fd 100644
--- a/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
@@ -26,6 +26,7 @@ in stdenv.mkDerivation {
   version = "17.10.4.1";
   src = fetchurl spec;
   nativeBuildInputs = [ gnused patchDylib];
+  dontBuild = true;
   installPhase = ''
     mkdir $out
     cp -r . $out
@@ -40,7 +41,6 @@ in stdenv.mkDerivation {
   fixupPhase = ''
     runHook preFixup
 
-
     patchDylib "$(ls -1 $out/lib/*.dylib)" "${lib.strings.makeLibraryPath [
         darwin.libiconv
         libcxx
