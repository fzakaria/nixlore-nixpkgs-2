From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nailgun: split into client and server
Date: Tue, 06 Dec 2022 04:24:19 +0000
Message-ID: <204732.patch.3c70b00f18e9@nixpkgs.nixlore.dev>
In-Reply-To: <204732@nixpkgs.nixlore.dev>
References: <204732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204732/commits/3c70b00f18e907547a7e7e118cc2e55d1509a8e0
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nailgun/default.nix | 73 +++++++++++++++-------
 1 file changed, 51 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/tools/nailgun/default.nix b/pkgs/development/tools/nailgun/default.nix
index d5799b599a2a..2d8b075a685c 100644
--- a/pkgs/development/tools/nailgun/default.nix
+++ b/pkgs/development/tools/nailgun/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchMavenArtifact, fetchFromGitHub, jre, makeWrapper }:
+{ lib, stdenv, stdenvNoCC, fetchMavenArtifact, fetchFromGitHub, jre, makeWrapper, symlinkJoin }:
 
 let
   version = "1.0.0";
@@ -8,33 +8,62 @@ let
     inherit version;
     sha256 = "1mk8pv0g2xg9m0gsb96plbh6mc24xrlyrmnqac5mlbl4637l4q95";
   };
-in
-stdenv.mkDerivation {
-  pname = "nailgun";
-  inherit version;
 
-  src = fetchFromGitHub {
-    owner = "facebook";
-    repo = "nailgun";
-    rev = "nailgun-all-v${version}";
-    sha256 = "1syyk4ss5vq1zf0ma00svn56lal53ffpikgqgzngzbwyksnfdlh6";
+  commonMeta = {
+    license = lib.licenses.asl20;
+    homepage = "http://www.martiansoftware.com/nailgun/";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ];
+  };
+
+  server = stdenvNoCC.mkDerivation {
+    pname = "nailgun-server";
+    inherit version;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    dontUnpack = true;
+    installPhase = ''
+      runHook preInstall
+
+      makeWrapper ${jre}/bin/java $out/bin/ng-server \
+        --add-flags '-classpath ${nailgun-server.jar}:$CLASSPATH com.facebook.nailgun.NGServer'
+
+      runHook postInstall
+    '';
+
+    meta = commonMeta // {
+      description = "Server for running Java programs from the command line without incurring the JVM startup overhead";
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    };
   };
 
-  makeFlags = [ "PREFIX=$(out)" ];
+  client = stdenv.mkDerivation {
+    pname = "nailgun-client";
+    inherit version;
 
-  nativeBuildInputs = [ makeWrapper ];
+    src = fetchFromGitHub {
+      owner = "facebook";
+      repo = "nailgun";
+      rev = "nailgun-all-v${version}";
+      sha256 = "1syyk4ss5vq1zf0ma00svn56lal53ffpikgqgzngzbwyksnfdlh6";
+    };
 
-  postInstall = ''
-    makeWrapper ${jre}/bin/java $out/bin/ng-server \
-      --add-flags '-classpath ${nailgun-server.jar}:$CLASSPATH com.facebook.nailgun.NGServer'
-  '';
+    makeFlags = [ "PREFIX=$(out)" ];
 
-  meta = with lib; {
+    meta = commonMeta // {
+      description = "Client for running Java programs from the command line without incurring the JVM startup overhead";
+    };
+  };
+in
+symlinkJoin rec {
+  pname = "nailgun";
+  inherit client server version;
+
+  name = "${pname}-${version}";
+  paths = [ client server ];
+
+  meta = commonMeta // {
     description = "Client, protocol, and server for running Java programs from the command line without incurring the JVM startup overhead";
-    homepage = "http://www.martiansoftware.com/nailgun/";
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    license = licenses.asl20;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ ];
   };
 }
