From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.cozy: Fix build.
Date: Fri, 26 Jun 2020 09:11:29 +0000
Message-ID: <91575.patch.5b22ed54779e@nixpkgs.nixlore.dev>
In-Reply-To: <91575@nixpkgs.nixlore.dev>
References: <91575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91575/commits/5b22ed54779ed26cc563cdc4bcb62c45c07ee75d
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #57028.

The bin/cozy binary has a pkg_resources problem with Z3, though.
---
 pkgs/development/python-modules/cozy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cozy/default.nix b/pkgs/development/python-modules/cozy/default.nix
index c55c85c3dfd7..b75d02cf9f65 100644
--- a/pkgs/development/python-modules/cozy/default.nix
+++ b/pkgs/development/python-modules/cozy/default.nix
@@ -17,8 +17,10 @@ buildPythonPackage {
   };
 
   # Yoink the Z3 dependency name, because our Z3 package doesn't provide it.
+  # Change the dictionaries version from ==0.0.1 to be any version.
   postPatch = ''
     sed -i -e '/z3-solver/d' requirements.txt
+    sed -i -e '/dictionaries/c\dictionaries' requirements.txt
   '';
 
   # Tests are not correctly set up in the source tree.
