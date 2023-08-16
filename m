From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.pkgs.cmake: add __version__ to stub
Date: Wed, 16 Aug 2023 23:12:07 +0000
Message-ID: <249644.patch.adf01a3233d7@nixpkgs.nixlore.dev>
In-Reply-To: <249644@nixpkgs.nixlore.dev>
References: <249644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249644/commits/adf01a3233d7c89a4fd7dcd0c867513aec634740
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmake/default.nix            | 1 +
 pkgs/development/python-modules/cmake/stub/cmake/__init__.py | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/cmake/default.nix b/pkgs/development/python-modules/cmake/default.nix
index 9400d4a884a3..c9ee7d11c8fb 100644
--- a/pkgs/development/python-modules/cmake/default.nix
+++ b/pkgs/development/python-modules/cmake/default.nix
@@ -16,6 +16,7 @@ buildPythonPackage rec {
       --subst-var version
 
     substituteInPlace "$sourceRoot/cmake/__init__.py" \
+      --subst-var version \
       --subst-var-by CMAKE_BIN_DIR "${cmake}/bin"
   '';
 
diff --git a/pkgs/development/python-modules/cmake/stub/cmake/__init__.py b/pkgs/development/python-modules/cmake/stub/cmake/__init__.py
index db309957547c..512a13f3d94a 100644
--- a/pkgs/development/python-modules/cmake/stub/cmake/__init__.py
+++ b/pkgs/development/python-modules/cmake/stub/cmake/__init__.py
@@ -2,6 +2,8 @@ import os
 import subprocess
 import sys
 
+__version__ = '@version@'
+
 CMAKE_BIN_DIR = '@CMAKE_BIN_DIR@'
 
 def _program(name, args):
