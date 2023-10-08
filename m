From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Sun, 08 Oct 2023 10:04:42 +0000
Message-ID: <258614.c1751982908@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1751982908
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @misuzu Looks like the patch isn't relevant anymore? Tried updating it but the section of the file which it applied for doesn't exist anymore. I've removed the patch so it should work now.

LLDBConfig.cmake got renamed to LLDBStandalone.cmake, so the resource-dir patch will need updating, something like this (untested):

```diff
index 3e1a8b7d7142..0f2a23e41be5 100644
--- a/pkgs/development/compilers/llvm/git/lldb/resource-dir.patch
+++ b/pkgs/development/compilers/llvm/git/lldb/resource-dir.patch
@@ -1,7 +1,7 @@
-diff --git a/cmake/modules/LLDBConfig.cmake b/cmake/modules/LLDBConfig.cmake
+diff --git a/cmake/modules/LLDBConfig.cmake b/cmake/modules/LLDBStandalone.cmake
 index ec06ba285f27..286162f098fb 100644
---- a/cmake/modules/LLDBConfig.cmake
-+++ b/cmake/modules/LLDBConfig.cmake
+--- a/cmake/modules/LLDBStandalone.cmake
++++ b/cmake/modules/LLDBStandalone.cmake
 @@ -290,7 +290,8 @@ if (NOT TARGET clang-resource-headers)
    # could be and pick the first that exists.
```
