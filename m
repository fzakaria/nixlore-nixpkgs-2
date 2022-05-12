From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/sphinx/default.nix
Date: Thu, 12 May 2022 00:48:16 +0000
Message-ID: <172642.patch.c9e09328b67d@nixpkgs.nixlore.dev>
In-Reply-To: <172642@nixpkgs.nixlore.dev>
References: <172642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172642/commits/c9e09328b67d6e7fcc7c187b18bfd8ec34e145d0
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index 1895db76655c..4639cf43d31b 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -52,9 +52,8 @@ buildPythonPackage rec {
     substituteInPlace setup.py \
       --replace "docutils>=0.14,<0.18" "docutils>=0.14"
 
+    # remove impurity caused by date inclusion 
     # https://github.com/sphinx-doc/sphinx/blob/master/setup.cfg#L4-L6
-    # we use a version tag
-    # impurity
     substituteInPlace setup.cfg \
       --replace "tag_build = .dev" "" \
       --replace "tag_date = true" ""
