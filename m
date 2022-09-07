From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyd: properly handle the python script
Date: Wed, 07 Sep 2022 09:36:17 +0000
Message-ID: <190110.patch.9e688d237ddf@nixpkgs.nixlore.dev>
In-Reply-To: <190110@nixpkgs.nixlore.dev>
References: <190110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190110/commits/9e688d237ddf7b40e8f0d8e8fe1253a1ab24021e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/keyd/default.nix | 37 +++++++++++++++++++++---
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/inputmethods/keyd/default.nix b/pkgs/tools/inputmethods/keyd/default.nix
index 0e323ffeb102..4da42e52eaa6 100644
--- a/pkgs/tools/inputmethods/keyd/default.nix
+++ b/pkgs/tools/inputmethods/keyd/default.nix
@@ -4,10 +4,11 @@
 , cmake
 , pkg-config
 , systemd
+, runtimeShell
+, python3
 }:
 
-stdenv.mkDerivation rec {
-  pname = "keyd";
+let
   version = "2.4.2";
 
   src = fetchFromGitHub {
@@ -17,11 +18,38 @@ stdenv.mkDerivation rec {
     hash = "sha256-QWr+xog16MmybhQlEWbskYa/dypb9Ld54MOdobTbyMo=";
   };
 
+  pypkgs = python3.pkgs;
+
+  appMap = pypkgs.buildPythonApplication rec {
+    pname = "keyd-application-mapper";
+    inherit version src;
+    format = "other";
+
+    postPatch = ''
+      substituteInPlace scripts/${pname} \
+        --replace /bin/sh ${runtimeShell}
+    '';
+
+    propagatedBuildInputs = with pypkgs; [ xlib ];
+
+    dontBuild = true;
+
+    installPhase = ''
+      install -Dm555 -t $out/bin scripts/${pname}
+    '';
+
+    meta.mainProgram = pname;
+  };
+
+in
+stdenv.mkDerivation rec {
+  pname = "keyd";
+  inherit version src;
+
   postPatch = ''
     substituteInPlace Makefile \
       --replace DESTDIR= DESTDIR=${placeholder "out"} \
-      --replace /usr "" \
-      --replace /var/log/keyd.log /var/log/keyd/keyd.log
+      --replace /usr ""
 
     substituteInPlace keyd.service \
       --replace /usr/bin $out/bin
@@ -32,6 +60,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   postInstall = ''
+    ln -sf ${lib.getExe appMap} $out/bin/${appMap.pname}
     rm -rf $out/etc
   '';
 
