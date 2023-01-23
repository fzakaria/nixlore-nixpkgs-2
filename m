From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.monty: fix tests
Date: Mon, 23 Jan 2023 21:50:48 +0000
Message-ID: <212320.patch.a1dd255fc0ba@nixpkgs.nixlore.dev>
In-Reply-To: <212320@nixpkgs.nixlore.dev>
References: <212320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212320/commits/a1dd255fc0ba97d0c777e8d565e982b26e536624
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/monty/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/monty/default.nix b/pkgs/development/python-modules/monty/default.nix
index 8156764dee41..f659e9a86ebc 100644
--- a/pkgs/development/python-modules/monty/default.nix
+++ b/pkgs/development/python-modules/monty/default.nix
@@ -20,8 +20,9 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "materialsvirtuallab";
     repo = pname;
-    rev = "refs/tags/v${version}";
-    sha256 = "sha256-7ToNiRSWxe9nNcaWWmS6bhVqWMEwXN4uiwtjAmuK5qw=";
+    # tagged commit doesn't include all test files
+    rev = "dd2aa000333977d0848f0b62849083c118f99181";
+    hash = "sha256-f4IgSOzTPGzFCOxkZ9Zy22oCka9MHXGL2AgBC6qC6jU=";
   };
 
   postPatch = ''
