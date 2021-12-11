From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3.pkgs.datatable: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:17 +0000
Message-ID: <150251.patch.f1bba49a8b2a@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/f1bba49a8b2a8b97c9229d51c4a116a1a939c0a6
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/datatable/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/datatable/default.nix b/pkgs/development/python-modules/datatable/default.nix
index 9008270fc79e..5495d0ba0da7 100644
--- a/pkgs/development/python-modules/datatable/default.nix
+++ b/pkgs/development/python-modules/datatable/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildPythonPackage, fetchPypi, pythonOlder
+{ stdenv, lib, buildPythonPackage, fetchFromGitHub, pythonOlder
 , pipInstallHook, writeText
 , blessed
 , docutils
@@ -13,9 +13,11 @@ buildPythonPackage rec {
   version = "0.11.0";
   disabled = pythonOlder "3.5";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "19c602711e00f72e9ae296d8fa742d46da037c2d3a2d254bdf68f817a8da76bb";
+  src = fetchFromGitHub {
+     owner = "h2oai";
+     repo = "datatable";
+     rev = "v0.11.0";
+     sha256 = "0isf66dahz403y96zph9cs509q1fsfw45ksrknmrfvy8dxq2zpxl";
   };
   # authors seem to have created their own build system
   format = "other";
