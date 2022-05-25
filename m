From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pygit2: add missing input
Date: Wed, 25 May 2022 14:44:53 +0000
Message-ID: <174525.patch.357ed68213b4@nixpkgs.nixlore.dev>
In-Reply-To: <174525@nixpkgs.nixlore.dev>
References: <174525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174525/commits/357ed68213b459856795e8852821abc6ede6aee5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygit2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pygit2/default.nix b/pkgs/development/python-modules/pygit2/default.nix
index c2f96066c079..71589deae6f6 100644
--- a/pkgs/development/python-modules/pygit2/default.nix
+++ b/pkgs/development/python-modules/pygit2/default.nix
@@ -7,6 +7,7 @@
 , fetchPypi
 , isPyPy
 , libgit2
+, pycparser
 , pytestCheckHook
 , pythonOlder
 }:
@@ -33,6 +34,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     cached-property
+    pycparser
   ] ++ lib.optional (!isPyPy) [
     cffi
   ];
