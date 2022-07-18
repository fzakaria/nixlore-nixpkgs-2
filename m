From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.textx: Fix build
Date: Mon, 18 Jul 2022 20:57:07 +0000
Message-ID: <182012.patch.ebaef7867a55@nixpkgs.nixlore.dev>
In-Reply-To: <182012@nixpkgs.nixlore.dev>
References: <182012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182012/commits/ebaef7867a55f456aef5b77eaf50d97eedeed506
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textx/default.nix b/pkgs/development/python-modules/textx/default.nix
index 9243d3a3edb0..8b56e0fe739d 100644
--- a/pkgs/development/python-modules/textx/default.nix
+++ b/pkgs/development/python-modules/textx/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, python3
+, python
 , fetchFromGitHub
 , mkdocs
 , twine
@@ -53,7 +53,7 @@ let
 
     postInstall = ''
       # FileNotFoundError: [Errno 2] No such file or directory: '$out/lib/python3.10/site-packages/textx/textx.tx
-      cp "$src/textx/textx.tx" "$out/${python3.sitePackages}/${pname}/"
+      cp "$src/textx/textx.tx" "$out/lib/${python.libPrefix}/site-packages/${pname}/"
 
       # Install tests as the tests output.
       mkdir $testout
