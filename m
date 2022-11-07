From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <k@galkowski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] removed unneeded stuff
Date: Mon, 07 Nov 2022 02:03:40 +0000
Message-ID: <199955.patch.84ed0ad58ee8@nixpkgs.nixlore.dev>
In-Reply-To: <199955@nixpkgs.nixlore.dev>
References: <199955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199955/commits/84ed0ad58ee82caa5266dc9645ec8b0e57540711
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-new/COPYING     | 22 -------
 pkgs/development/lisp-modules-new/flake.lock  | 58 -------------------
 pkgs/development/lisp-modules-new/flake.nix   | 18 ------
 pkgs/development/lisp-modules-new/readme.md   |  5 ++
 .../lisp-modules-new/testFixDuplicateAsds.nix | 40 -------------
 5 files changed, 5 insertions(+), 138 deletions(-)
 delete mode 100644 pkgs/development/lisp-modules-new/COPYING
 delete mode 100644 pkgs/development/lisp-modules-new/flake.lock
 delete mode 100644 pkgs/development/lisp-modules-new/flake.nix
 delete mode 100644 pkgs/development/lisp-modules-new/testFixDuplicateAsds.nix

diff --git a/pkgs/development/lisp-modules-new/COPYING b/pkgs/development/lisp-modules-new/COPYING
deleted file mode 100644
index ec0087f0a9e8..000000000000
--- a/pkgs/development/lisp-modules-new/COPYING
+++ /dev/null
@@ -1,22 +0,0 @@
-Copyright 2021,2022 Kasper Gałkowski
-
-Redistribution and use in source and binary forms, with or without
-modification, are permitted provided that the following conditions are met:
-
-1. Redistributions of source code must retain the above copyright notice, this
-   list of conditions and the following disclaimer.
-
-2. Redistributions in binary form must reproduce the above copyright notice,
-   this list of conditions and the following disclaimer in the documentation
-   and/or other materials provided with the distribution.
-
-THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
-AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
-IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
-DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
-FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
-DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
-SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
-CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
-OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
-OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
diff --git a/pkgs/development/lisp-modules-new/flake.lock b/pkgs/development/lisp-modules-new/flake.lock
deleted file mode 100644
index e03d05bc099e..000000000000
--- a/pkgs/development/lisp-modules-new/flake.lock
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  "nodes": {
-    "dev": {
-      "inputs": {
-        "nixpkgs": "nixpkgs"
-      },
-      "locked": {
-        "lastModified": 1666824584,
-        "narHash": "sha256-+N5ceD6xXv18i5xJun7WhyMyUsduCOWKCcHjuCCXOwM=",
-        "owner": "uthar",
-        "repo": "dev",
-        "rev": "44f7156f58fad68c1c9677bc717f43b531131835",
-        "type": "github"
-      },
-      "original": {
-        "owner": "uthar",
-        "repo": "dev",
-        "type": "github"
-      }
-    },
-    "nixpkgs": {
-      "locked": {
-        "lastModified": 1662934689,
-        "narHash": "sha256-mXi8hmhiunOVTeHiuouWXb0vTqjzp9v9kshMmI561Us=",
-        "owner": "NixOS",
-        "repo": "nixpkgs",
-        "rev": "a0b7e70db7a55088d3de0cc370a59f9fbcc906c3",
-        "type": "github"
-      },
-      "original": {
-        "id": "nixpkgs",
-        "type": "indirect"
-      }
-    },
-    "nixpkgs_2": {
-      "locked": {
-        "lastModified": 1663634720,
-        "narHash": "sha256-wMYXWKgysznBUHmvq5fN0uzUTNpnBLREPupM17xP8MY=",
-        "owner": "NixOS",
-        "repo": "nixpkgs",
-        "rev": "998f0f7924198b2460458728de59fe738997f28e",
-        "type": "github"
-      },
-      "original": {
-        "id": "nixpkgs",
-        "type": "indirect"
-      }
-    },
-    "root": {
-      "inputs": {
-        "dev": "dev",
-        "nixpkgs": "nixpkgs_2"
-      }
-    }
-  },
-  "root": "root",
-  "version": 7
-}
diff --git a/pkgs/development/lisp-modules-new/flake.nix b/pkgs/development/lisp-modules-new/flake.nix
deleted file mode 100644
index 095ee71abced..000000000000
--- a/pkgs/development/lisp-modules-new/flake.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-
-  description = "Utilities for packaging ASDF Common Lisp systems";
-
-  inputs.nixpkgs.url = "nixpkgs";
-  inputs.dev.url = "github:uthar/dev";
-
-  outputs = { self, nixpkgs, dev }:
-    let
-      pkgs = nixpkgs.legacyPackages.x86_64-linux;
-      clasp = dev.outputs.packages.x86_64-linux.clasp;
-    in
-    {
-      lib = pkgs.callPackage (import ./. { claspPkg = clasp; }) {};
-      devShells.x86_64-linux.default = pkgs.callPackage ./shell.nix {};
-    };
-
-}
diff --git a/pkgs/development/lisp-modules-new/readme.md b/pkgs/development/lisp-modules-new/readme.md
index 04221fd34603..c748dabcf191 100644
--- a/pkgs/development/lisp-modules-new/readme.md
+++ b/pkgs/development/lisp-modules-new/readme.md
@@ -27,6 +27,11 @@ result/bin/sbcl
 nix-shell --run 'sbcl --script ql-import.lisp'
 ```
 
+#### Test build of packages
+```
+(cd test;  sbcl --script test.lisp ccl)
+```
+
 ## Documentation
 
 See `doc` directory.
diff --git a/pkgs/development/lisp-modules-new/testFixDuplicateAsds.nix b/pkgs/development/lisp-modules-new/testFixDuplicateAsds.nix
deleted file mode 100644
index 697fc38060e4..000000000000
--- a/pkgs/development/lisp-modules-new/testFixDuplicateAsds.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-# nix repl script
-
-:l .
-libs = [ sbclPackages.xpath_slash_test ]
-libsFlat = flattenedDeps libs
-asdCounts = frequencies (concatMap (getAttr "asds") libsFlat)
-libsFlat
-asdCounts
-duplicates = attrNames (filterAttrs (n: v: v > 1) asdCounts)
-duplicates
-asd = "xpath"
-providers = filter (lib: elem asd lib.asds) libsFlat
-providers
-lispLibs = unique (concatMap (lib: lib.lispLibs) providers)
-lispLibs
-systems = unique (concatMap (lib: lib.systems) providers)
-systems
-makeAttrName asd
-master = sbclPackages.xpath
-master
-circular = filter (lib: elem asd (concatMap (getAttr "asds") lib.lispLibs)) (flattenedDeps lispLibs)
-circular
-circularAsds = concatMap (getAttr "asds") circular
-circularSystems = concatMap (getAttr "systems") circular
-circularLibs = concatMap (getAttr "lispLibs") circular
-circularAsds
-circularSystems
-circularLibs
-lispLibs
-systems
-master
-libsFlat
-providers
-lispLibs
-systems
-circular
-circular = filter (lib: elem asd (concatMap (getAttr "asds") lib.lispLibs)) [master] ++ (flattenedDeps lispLibs)
-circular
-circular = filter (lib: elem asd (concatMap (getAttr "asds") lib.lispLibs)) (flattenedDeps lispLibs)
-circular
