From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Verible: compile on Linux and Darwin.
Date: Sun, 05 Feb 2023 18:46:36 +0000
Message-ID: <214797.patch.b50da2c430fe@nixpkgs.nixlore.dev>
In-Reply-To: <214797@nixpkgs.nixlore.dev>
References: <214797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214797/commits/b50da2c430fe1f38fa1fcde9aa8bb8abb6ac7e3c
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Widening the scope of compiled platforms to include Darwin
(was: Linux only).

Signed-off-by: Henner Zeller <h.zeller@acm.org>
---
 .../language-servers/verible/default.nix      | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/language-servers/verible/default.nix b/pkgs/development/tools/language-servers/verible/default.nix
index 91ac7b7bce05..66a47c977e42 100644
--- a/pkgs/development/tools/language-servers/verible/default.nix
+++ b/pkgs/development/tools/language-servers/verible/default.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  system = stdenv.hostPlatform.system;
+  arch = lib.elemAt (lib.splitString "-" stdenv.hostPlatform.system) 0;
 in
 buildBazelPackage rec {
   pname = "verible";
@@ -41,6 +41,12 @@ buildBazelPackage rec {
     "--//bazel:use_local_flex_bison"
     "--javabase=@bazel_tools//tools/jdk:remote_jdk11"
     "--host_javabase=@bazel_tools//tools/jdk:remote_jdk11"
+  ]
+  ++ lib.optionals stdenv.cc.isClang [   # Issue #150655 workaround
+    "--cxxopt=-x"
+    "--cxxopt=c++"
+    "--host_cxxopt=-x"
+    "--host_cxxopt=c++"
   ];
 
   fetchAttrs = {
@@ -49,9 +55,9 @@ buildBazelPackage rec {
     # of the output derivation ? Is there a more robust way to do this ?
     # (Hashes extracted from the ofborg build logs)
     sha256 = {
-      aarch64-linux = "sha256-dYJoae3+u+gpULHS8nteFzzL974cVJ+cJzeG/Dz2HaQ=";
-      x86_64-linux = "sha256-Jd99+nhqgZ2Gwd78eyXfnSSfbl8C3hoWkiUnzJG1jqM=";
-    }.${system} or (throw "No hash for system: ${system}");
+      aarch64 = "sha256-dYJoae3+u+gpULHS8nteFzzL974cVJ+cJzeG/Dz2HaQ=";
+      x86_64 = "sha256-Jd99+nhqgZ2Gwd78eyXfnSSfbl8C3hoWkiUnzJG1jqM=";
+    }.${arch} or (throw "No hash for arch: ${arch}");
   };
 
   nativeBuildInputs = [
@@ -102,7 +108,10 @@ buildBazelPackage rec {
     homepage = "https://github.com/chipsalliance/verible";
     description = "Suite of SystemVerilog developer tools. Including a style-linter, indexer, formatter, and language server.";
     license = licenses.asl20;
-    platforms = platforms.linux;
+    # Because our fixed output derivation hash is specific to platform,
+    # we need to narrow available platforms here.
+    platforms = [ "aarch64-linux"  "x86_64-linux"
+                  "aarch64-darwin" "x86_64-darwin" ];
     maintainers = with maintainers; [ hzeller newam ];
   };
 }
