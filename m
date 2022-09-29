From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nim: unescape "\ " before splitting NIX_LDFLAGS
Date: Thu, 29 Sep 2022 14:55:03 +0000
Message-ID: <193539.patch.2fad1ace9ef7@nixpkgs.nixlore.dev>
In-Reply-To: <193539@nixpkgs.nixlore.dev>
References: <193539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193539/commits/2fad1ace9ef726e70c45c8602f5423e6e455c895
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref #190126
---
 pkgs/development/compilers/nim/nixbuild.patch | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/nim/nixbuild.patch b/pkgs/development/compilers/nim/nixbuild.patch
index bdfd04744e16..afadd16602bd 100644
--- a/pkgs/development/compilers/nim/nixbuild.patch
+++ b/pkgs/development/compilers/nim/nixbuild.patch
@@ -1,14 +1,3 @@
-commit 164ba50fc74b980f77047080b2ae1ea099ae9b27
-Author: Emery Hemingway <ehmry@posteo.net>
-Date:   Mon Sep 7 14:09:22 2020 +0200
-
-    Load libaries by absolute path on NixOS
-    
-    If "nixbuild" is defined then choose dynamic runtime libraries by
-    searching $NIX_LDFLAGS at compile-time.
-    
-    Fix #15194
-
 diff --git a/lib/pure/dynlib.nim b/lib/pure/dynlib.nim
 index f31ae94dd..debed9c07 100644
 --- a/lib/pure/dynlib.nim
@@ -37,7 +26,7 @@ index f31ae94dd..debed9c07 100644
 +    # to enable this behavior by default.
 +    #
 +    var libDirs = split(getEnv("LD_LIBRARY_PATH"), ':')
-+    for flag in split(getEnv("NIX_LDFLAGS")):
++    for flag in split(replace(getEnv("NIX_LDFLAGS"), "\\ ", " ")):
 +      if flag.startsWith("-L"):
 +        libDirs.add(flag[2..flag.high])
 +    for lib in dest:
