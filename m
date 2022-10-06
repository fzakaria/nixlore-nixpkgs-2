From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] netbsd.install: Use `writeShellScript`
Date: Thu, 06 Oct 2022 04:57:24 +0000
Message-ID: <194698.patch.e3137f73fd85@nixpkgs.nixlore.dev>
In-Reply-To: <194698@nixpkgs.nixlore.dev>
References: <194698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194698/commits/e3137f73fd85d6b63a04b4e2d94f48d2f68113f3
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/netbsd/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 82e7dafdd3b4..8e120cd19a84 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -3,7 +3,7 @@
 , buildPackages, splicePackages, newScope
 , bsdSetupHook, makeSetupHook, fetchcvs, groff, mandoc, byacc, flex
 , zlib
-, writeScript, writeText, runtimeShell, symlinkJoin
+, writeShellScript, writeText, runtimeShell, symlinkJoin
 }:
 
 let
@@ -281,8 +281,7 @@ in lib.makeScopeWithSplicing
 
   # HACK: to ensure parent directories exist. This emulates GNU
   # install’s -D option. No alternative seems to exist in BSD install.
-  install = let binstall = writeScript "binstall" ''
-    #!${runtimeShell}
+  install = let binstall = writeShellScript "binstall" ''
     set -eu
     for last in "$@"; do true; done
     mkdir -p $(dirname $last)
