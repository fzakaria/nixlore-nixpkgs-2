From: "seb314" <sebastian.bachem@tum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] matrix-commander: cleanups & potential dep fixes
Date: Mon, 19 Apr 2021 20:26:30 +0000
Message-ID: <119895.patch.a404f5ed637f@nixpkgs.nixlore.dev>
In-Reply-To: <119895@nixpkgs.nixlore.dev>
References: <119895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119895/commits/a404f5ed637fb1e9d2097c9a972f1c9ca3143863
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apply most SuperSandro2000's review comments;

used python3.withPackages -- this might be the correct
way to get runtime python dependencies to work even
when matrix-commander is a dependency of another packages
(as opposed to testing in nix-shell). I'm not sure though.

aiofiles seemed to be a missing runtime dependency when called
from another (nix-packaged, jvm-based) app -- there was an
import error without it.

cacerts might require explicit pinning, as described here:
https://gist.github.com/CMCDragonkai/1ae4f4b5edeb021ca7bb1d271caca999
(relevant snippet: wrapProgram $out/bin/program \
  --set SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"
  )
---
 .../matrix-commander/default.nix              | 28 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
index b74cc9f59123..96877594a8b6 100644
--- a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
+++ b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
@@ -1,24 +1,26 @@
-{ pkgs, fetchFromGitHub, lib }:
+{ stdenv, lib, fetchFromGitHub, cacert, python3 }:
 
-pkgs.stdenv.mkDerivation {
-  name = "matrix-commander";
+stdenv.mkDerivation {
+  pname = "matrix-commander";
+  version = "unstable-2021-04-18";
 
   src = fetchFromGitHub {
     owner = "8go";
     repo = "matrix-commander";
-    rev = "379bc7446f790eaf5b3b54225ad65e0f0c78637d";
-    sha256 = "1cny7z793ln4xgf7cbgfd0jd4hi8mp8qr91siqjhy0nmyd9lmszv";
+    rev = "3e89a5f4c98dd191880ae371cc63eb9282d7d91f";
+    sha256 = "08nwwszp1kv5b7bgf6mmfn42slxkyhy98x18xbn4pglc4bj32iql";
   };
 
-  propagatedBuildInputs = [
-    pkgs.cacert ] ++
-    (with pkgs.python38Packages; [
+  buildInputs = [
+    cacert
+    (python3.withPackages(ps: with ps; [
       matrix-nio
       magic
       markdown
       pillow
       urllib3
-    ]);
+      aiofiles
+    ]))];
 
   installPhase = ''
     mkdir -p $out/bin
@@ -26,11 +28,11 @@ pkgs.stdenv.mkDerivation {
     chmod +x $out/bin/matrix-commander
   '';
 
-  meta = {
+  meta = with lib; {
     description = "Simple but convenient CLI-based Matrix client app for sending and receiving";
     homepage = "https://github.com/8go/matrix-commander";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.seb314 ];
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.seb314 ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 37eabb52a902..b982acbd195f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23946,7 +23946,7 @@ in
       canonicaljson;
   };
 
-  matrix-commander = callPackage ../applications/networking/instant-messengers/matrix-commander {};
+  matrix-commander = callPackage ../applications/networking/instant-messengers/matrix-commander { };
 
   matrix-dl = callPackage ../applications/networking/instant-messengers/matrix-dl { };
 
