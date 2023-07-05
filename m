From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] waylock: update to use buildZigPackage
Date: Wed, 05 Jul 2023 18:39:49 +0000
Message-ID: <241741.patch.b4a3df9c7be2@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741/commits/b4a3df9c7be23ba516eadf53de7176ea82d8045c
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/waylock/default.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/waylock/default.nix b/pkgs/applications/misc/waylock/default.nix
index 499f1b44db4f..f8bc5f0d4a0b 100644
--- a/pkgs/applications/misc/waylock/default.nix
+++ b/pkgs/applications/misc/waylock/default.nix
@@ -9,7 +9,8 @@
 , libxkbcommon
 , pam
 }:
-stdenv.mkDerivation rec {
+
+zig.buildZigPackage rec {
   pname = "waylock";
   version = "0.6.2";
 
@@ -21,7 +22,7 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ zig wayland scdoc pkg-config ];
+  nativeBuildInputs = [ wayland scdoc pkg-config ];
 
   buildInputs = [
     wayland-protocols
@@ -30,16 +31,9 @@ stdenv.mkDerivation rec {
   ];
 
   dontConfigure = true;
+  strictDeps = false;
 
-  preBuild = ''
-    export HOME=$TMPDIR
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    zig build -Drelease-safe -Dman-pages -Dcpu=baseline --prefix $out install
-    runHook postInstall
-  '';
+  zigBuildFlags = [ "-Dman-pages" ];
 
   meta = with lib; {
     homepage = "https://github.com/ifreund/waylock";
