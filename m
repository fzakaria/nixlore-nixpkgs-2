From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jre-minimal: remove unnecessary test file
Date: Thu, 05 Aug 2021 07:22:19 +0000
Message-ID: <132742.patch.380b350fb3b1@nixpkgs.nixlore.dev>
In-Reply-To: <132742@nixpkgs.nixlore.dev>
References: <132742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132742/commits/380b350fb3b1dc3c0751a8aab88706d8366b4796
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we meant to move this file to `tests/test_jre_minimal.nix` but
somehow we accidentally duplicated it.
---
 .../compilers/openjdk/jre_minimal_test1.nix      | 16 ----------------
 1 file changed, 16 deletions(-)
 delete mode 100644 pkgs/development/compilers/openjdk/jre_minimal_test1.nix

diff --git a/pkgs/development/compilers/openjdk/jre_minimal_test1.nix b/pkgs/development/compilers/openjdk/jre_minimal_test1.nix
deleted file mode 100644
index eebd11fb2fdf..000000000000
--- a/pkgs/development/compilers/openjdk/jre_minimal_test1.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ runCommand
-, callPackage
-, jdk
-, jre_minimal
-}:
-
-let
-  hello = callPackage tests/hello.nix {
-    jdk = jdk;
-    jre = jre_minimal;
-  };
-in
-  runCommand "test" {} ''
-    ${hello}/bin/hello | grep "Hello, world!"
-    touch $out
-  ''
