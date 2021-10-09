From: "Jim Garrison" <jim@garrison.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] ekam: Address review comments from @SuperSandro2000
Date: Sat, 09 Oct 2021 02:44:52 +0000
Message-ID: <141064.patch.1b76d8814058@nixpkgs.nixlore.dev>
In-Reply-To: <141064@nixpkgs.nixlore.dev>
References: <141064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141064/commits/1b76d8814058c253b8e5d5086415347735b91562
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/build-managers/ekam/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/ekam/default.nix b/pkgs/development/tools/build-managers/ekam/default.nix
index 6a3d5058a37a..a5d7b759aa22 100644
--- a/pkgs/development/tools/build-managers/ekam/default.nix
+++ b/pkgs/development/tools/build-managers/ekam/default.nix
@@ -34,11 +34,14 @@ stdenv.mkDerivation {
   # so that causes the build to fail. So, we turn this off.
   #
   # See: https://nixos.wiki/wiki/Development_environment_with_nix-shell#Troubleshooting
-  buildPhase = ''
+  preBuild = ''
     unset NIX_ENFORCE_PURITY
-    make PARALLEL=$NIX_BUILD_CORES
   '';
 
+  makeFlags = [
+    "PARALLEL=$(NIX_BUILD_CORES)"
+  ];
+
   installPhase = ''
     mkdir $out
     cp -r bin $out
@@ -51,7 +54,9 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     description = ''Build system ("make" in reverse)'';
-    longDescription = ''Ekam ("make" spelled backwards) is a build system which automatically figures out what to build and how to build it purely based on the source code. No separate "makefile" is needed.'';
+    longDescription = ''
+      Ekam ("make" spelled backwards) is a build system which automatically figures out what to build and how to build it purely based on the source code. No separate "makefile" is needed.
+    '';
     homepage = "https://github.com/capnproto/ekam";
     license = licenses.asl20;
     platforms = platforms.linux;
