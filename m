From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] bpftune: unstable-2023-05-30 -> unstable-2023-07-11
Date: Thu, 29 Jun 2023 02:11:42 +0000
Message-ID: <240452.patch.975bd53d395a@nixpkgs.nixlore.dev>
In-Reply-To: <240452@nixpkgs.nixlore.dev>
References: <240452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240452/commits/975bd53d395a4fb674d02ce7ccff82045e9fcd67
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/oracle-samples/bpftune/compare/bfec6668db29ec83afe2b030440f4d8f1476c1a6...f2eb8e9c020261cc8c58b312841dec32d287a0cc
---
 pkgs/os-specific/linux/bpftune/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/bpftune/default.nix b/pkgs/os-specific/linux/bpftune/default.nix
index 089aee11fb3f..2cdbddc28593 100644
--- a/pkgs/os-specific/linux/bpftune/default.nix
+++ b/pkgs/os-specific/linux/bpftune/default.nix
@@ -12,20 +12,21 @@
 
 stdenv.mkDerivation rec {
   pname = "bpftune";
-  version = "unstable-2023-05-30";
+  version = "unstable-2023-07-11";
 
   src = fetchFromGitHub {
     owner = "oracle-samples";
     repo = "bpftune";
-    rev = "bfec6668db29ec83afe2b030440f4d8f1476c1a6";
-    hash = "sha256-is7y53c9pBSyywVW8hO0iHsVPQlsCb4LU/cJMGf9ua4=";
+    rev = "f2eb8e9c020261cc8c58b312841dec32d287a0cc";
+    hash = "sha256-M5Zl4TzifQ3TkmCEBgKtv/kwichUY0PXQaQQThkTn2Q=";
   };
 
   postPatch = ''
     # otherwise shrink rpath would drop $out/lib from rpath
     substituteInPlace src/Makefile \
-      --replace /lib64 /lib \
-      --replace /sbin  /bin
+      --replace /lib64   /lib \
+      --replace /sbin    /bin \
+      --replace ldconfig true
     substituteInPlace src/bpftune.service \
       --replace /usr/sbin/bpftune "$out/bin/bpftune"
     substituteInPlace include/bpftune/libbpftune.h \
@@ -47,6 +48,7 @@ stdenv.mkDerivation rec {
 
   makeFlags = [
     "prefix=${placeholder "out"}"
+    "confprefix=${placeholder "out"}/etc"
     "BPFTUNE_VERSION=${version}"
     "BPF_INCLUDE=${lib.getDev libbpf}/include"
     "NL_INCLUDE=${lib.getDev libnl}/include/libnl3"
