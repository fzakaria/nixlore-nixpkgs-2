From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] bump to version 7.0.1, update reference to pkg
Date: Tue, 21 Sep 2021 16:19:35 +0000
Message-ID: <138818.patch.dcc27851ae13@nixpkgs.nixlore.dev>
In-Reply-To: <138818@nixpkgs.nixlore.dev>
References: <138818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138818/commits/dcc27851ae13ed263214d076178b55187655dd8c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/onlyoffice-documentserver/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/onlyoffice-documentserver/default.nix b/pkgs/servers/onlyoffice-documentserver/default.nix
index 09a3d8a8dd5a..aa77ab3af3da 100644
--- a/pkgs/servers/onlyoffice-documentserver/default.nix
+++ b/pkgs/servers/onlyoffice-documentserver/default.nix
@@ -9,10 +9,10 @@
 
 stdenv.mkDerivation rec {
   pname = "onlyoffice-documentserver";
-  version = "7.0.0";
+  version = "7.0.1";
   src = fetchurl {
     url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${version}/onlyoffice-documentserver_amd64.deb";
-    sha256 = "sha256-JhUKaPYPreyWSR2lUlIfnfm8X7wvEYMof9Yd9Xm/NZc=";
+    sha256 = "sha256-5+Ii9CU3/xWUt8YclqpMavcXoKP6WBN/bh1UAnbBgCU=";
   };
 
   nativeBuildInputs = [
@@ -29,12 +29,12 @@ stdenv.mkDerivation rec {
     dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner
   '';
 
-  # docservice is a node program packaged using zeit/pkg.
+  # docservice is a node program packaged using vercel/pkg.
   # thus, it contains hardcoded offsets.
   # patchelf shifts these locations when it expands headers.
 
   # this could probably be generalised into allowing any program packaged
-  # with zeit/pkg to be run on nixos.
+  # with vercel/pkg to be run on nixos.
 
   preFixup = let
     libPath = lib.makeLibraryPath [stdenv.cc.cc];
