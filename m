From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/systems: revert #221707 if stdenv.hostPlatform.isPower
Date: Thu, 20 Jul 2023 02:47:52 +0000
Message-ID: <244436.patch.a37b21a402a4@nixpkgs.nixlore.dev>
In-Reply-To: <244436@nixpkgs.nixlore.dev>
References: <244436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244436/commits/a37b21a402a4cff6a4dd4c6840c9e59559aac6d0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/221707 broke the build on
powerpc64 by creating circular outpath dependencies.

This commit fixes the breakage on powerpc by reverting it if
stdenv.hostPlatform.isPower.

Closes #224694
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 1c244664975b..9ebdeb36605d 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -134,7 +134,10 @@ stdenv.mkDerivation ({
     fi
   '';
 
-  postUnpack = ''
+  # https://github.com/NixOS/nixpkgs/pull/221707 added the following
+  # postUnpack, which broke the build on powerpc by creating cyclic
+  # outpath references, so we disable it on that platform.
+  postUnpack = lib.optionalString (!stdenv.hostPlatform.isPower) ''
     mv -Tv "$sourceRoot" source 2>/dev/null || :
     export sourceRoot=$PWD/source
   '';
@@ -312,7 +315,7 @@ stdenv.mkDerivation ({
     unlink $out/lib/modules/${modDirVersion}/build
     unlink $out/lib/modules/${modDirVersion}/source
 
-    mkdir $dev/lib/modules/${modDirVersion}/build
+    mkdir $dev/lib/modules/${modDirVersion}/{build,source}
 
     cd $dev/lib/modules/${modDirVersion}/source
 
