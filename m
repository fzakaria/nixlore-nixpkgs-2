From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsjail: run newuidmap/newgidmap from PATH
Date: Tue, 19 Sep 2023 00:11:41 +0000
Message-ID: <255988.patch.6fd0956c734b@nixpkgs.nixlore.dev>
In-Reply-To: <255988@nixpkgs.nixlore.dev>
References: <255988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255988/commits/6fd0956c734b294111d52969a22d40e2e01c66cb
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, nsjail tries to run /usr/bin/new{u,g}idmap. This will likely work
on non-NixOS, but will obviously fail on NixOS. Therefore, b38dd07 patched the
package to get these binaries from the shadow package. Unfortunately, this is
not the correct solution because newuidmap and newgidmap need to be setuid
root to work correctly. Currently, uid/gid mapping does not work on any OS.

This patch makes nsjail look for the binaries on PATH. This requires switching
to execve() to execvpe() and specifying the binary names without an absolute
path.
---
 pkgs/tools/security/nsjail/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/nsjail/default.nix b/pkgs/tools/security/nsjail/default.nix
index 5abb9012b7d3..0df9881421c6 100644
--- a/pkgs/tools/security/nsjail/default.nix
+++ b/pkgs/tools/security/nsjail/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, autoconf, bison, flex, libtool, pkg-config, which
-, libnl, protobuf, protobufc, shadow, installShellFiles
+, libnl, protobuf, protobufc, installShellFiles
 }:
 
 stdenv.mkDerivation rec {
@@ -18,8 +18,12 @@ stdenv.mkDerivation rec {
   buildInputs = [ libnl protobuf protobufc ];
   enableParallelBuilding = true;
 
+  # newuidmap and newgidmap must be setuid root, so they can't be referenced
+  # directly from the shadow package. Instead, use execvpe() to find them on
+  # PATH.
   preBuild = ''
-    makeFlagsArray+=(USER_DEFINES='-DNEWUIDMAP_PATH=${shadow}/bin/newuidmap -DNEWGIDMAP_PATH=${shadow}/bin/newgidmap')
+    substituteInPlace subproc.cc --replace 'execve(' 'execvpe('
+    makeFlagsArray+=(USER_DEFINES='-DNEWUIDMAP_PATH=newuidmap -DNEWGIDMAP_PATH=newgidmap')
   '';
 
   installPhase = ''
