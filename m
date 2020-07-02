From: =?utf-8?q?Johannes_L=C3=B6tzsch?= <git@johannesloetzsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blockdiag: fix missing dependency
Date: Thu, 02 Jul 2020 23:53:26 +0000
Message-ID: <92108.patch.4eca928299ed@nixpkgs.nixlore.dev>
In-Reply-To: <92108@nixpkgs.nixlore.dev>
References: <92108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92108/commits/4eca928299edd906d19192488586d5c141d9cd2c
X-GitHub-Login: johannesloetzsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it yields „ModuleNotFoundError: No module named 'pkg_resources'“
---
 pkgs/development/python-modules/blockdiag/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/blockdiag/default.nix b/pkgs/development/python-modules/blockdiag/default.nix
index ceaa31874ecb..008ebf2da11d 100644
--- a/pkgs/development/python-modules/blockdiag/default.nix
+++ b/pkgs/development/python-modules/blockdiag/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
 
   buildInputs = [ pep8 nose unittest2 docutils ];
 
-  propagatedBuildInputs = [ pillow webcolors funcparserlib ];
+  propagatedBuildInputs = [ setuptools pillow webcolors funcparserlib ];
 
   # One test fails:
   #   ...
