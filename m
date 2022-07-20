From: "yuu" <yuuyin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.reqif: python3 -> python
Date: Wed, 20 Jul 2022 20:48:57 +0000
Message-ID: <182264.patch.ac5294fe01a1@nixpkgs.nixlore.dev>
In-Reply-To: <182264@nixpkgs.nixlore.dev>
References: <182264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182264/commits/ac5294fe01a119db689668be0fdf4c1aff65b4de
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jonas Heinrich <onny@project-insanity.org>
Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
Co-authored-by: Martin Weinelt <hexa@darmstadt.ccc.de>
---
 pkgs/development/python-modules/reqif/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reqif/default.nix b/pkgs/development/python-modules/reqif/default.nix
index 3f8376f659ef..ace3052e5a9c 100644
--- a/pkgs/development/python-modules/reqif/default.nix
+++ b/pkgs/development/python-modules/reqif/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, python3
+, python
 , pythonOlder
 , fetchFromGitHub
 , poetry-core
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace ./tests/unit/conftest.py --replace \
        "os.path.abspath(os.path.join(__file__, \"../../../../reqif\"))" \
-      "\"${placeholder "out"}/${python3.sitePackages}/reqif\""
+      "\"${placeholder "out"}/${python.sitePackages}/reqif\""
     substituteInPlace pyproject.toml --replace "^" ">="
     substituteInPlace requirements.txt --replace "==" ">="
   '';
