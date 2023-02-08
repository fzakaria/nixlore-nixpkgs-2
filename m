From: "Jente Hidskes Ankarberg" <jente@griffin.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] foundationdb: remove unused with builtins
Date: Wed, 08 Feb 2023 16:31:53 +0000
Message-ID: <215336.patch.2f3759f4ff06@nixpkgs.nixlore.dev>
In-Reply-To: <215336@nixpkgs.nixlore.dev>
References: <215336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215336/commits/2f3759f4ff06ae7c7df8f465c3fef28537081f14
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/foundationdb/cmake.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/foundationdb/cmake.nix b/pkgs/servers/foundationdb/cmake.nix
index e381ab467651..dc4df269eb5a 100644
--- a/pkgs/servers/foundationdb/cmake.nix
+++ b/pkgs/servers/foundationdb/cmake.nix
@@ -11,8 +11,7 @@
 let
   stdenv = if useClang then llvmPackages.libcxxStdenv else gccStdenv;
 
-  tests = with builtins;
-    builtins.replaceStrings [ "\n" ] [ " " ] (lib.fileContents ./test-list.txt);
+  tests = builtins.replaceStrings [ "\n" ] [ " " ] (lib.fileContents ./test-list.txt);
 
   makeFdb =
     { version
