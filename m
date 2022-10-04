From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] testing
Date: Tue, 04 Oct 2022 12:34:16 +0000
Message-ID: <194412.patch.681bf1634c0a@nixpkgs.nixlore.dev>
In-Reply-To: <194412@nixpkgs.nixlore.dev>
References: <194412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194412/commits/681bf1634c0a5ff54cb8c93d5ceb9d2d031dd7fc
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/mkosi/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
index dcca2dec6b6c..72b56be394ed 100644
--- a/pkgs/tools/virtualization/mkosi/default.nix
+++ b/pkgs/tools/virtualization/mkosi/default.nix
@@ -3,6 +3,7 @@
 , python3
 , stdenv
 , glibc
+, glib
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -19,14 +20,20 @@ python3.pkgs.buildPythonApplication rec {
   src = /home/onny/projects/mkosi;
   unpackPhase = ''cp -r --no-preserve=mode $src/* .'';
 
+  # Fix ctypes finding library
+  # https://github.com/NixOS/nixpkgs/issues/7307
+  patchPhase = lib.optionalString stdenv.isLinux ''
+    substituteInPlace mkosi/__init__.py --replace \
+      'ctypes.util.find_library("c")' "'${stdenv.cc.libc}/lib/libc.so.6'"
+  '';
+
   propagatedBuildInputs = with python3.pkgs; [
     pexpect
   ];
 
   postInstall = ''
     wrapProgram $out/bin/mkosi \
-      --prefix PYTHONPATH : "$PYTHONPATH" \
-      --prefix LD_LIBRARY_PATH :"${lib.makeLibraryPath [ stdenv.cc.libc.out glibc.out ]}"
+      --prefix PYTHONPATH : "$PYTHONPATH"
   '';
 
   disabledTests = [
