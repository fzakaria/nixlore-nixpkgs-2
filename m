From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python3.pkgs.dateutils: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:18 +0000
Message-ID: <150251.patch.334bf155b0f8@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/334bf155b0f83cb6205bffcd427754e5549a5b62
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/dateutils/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dateutils/default.nix b/pkgs/development/python-modules/dateutils/default.nix
index faa3b1155483..9af93e3c1957 100644
--- a/pkgs/development/python-modules/dateutils/default.nix
+++ b/pkgs/development/python-modules/dateutils/default.nix
@@ -1,12 +1,14 @@
-{ lib, buildPythonPackage, fetchPypi, python-dateutil, pytz }:
+{ lib, buildPythonPackage, fetchFromGitHub, python-dateutil, pytz }:
 
 buildPythonPackage rec {
   pname = "dateutils";
   version = "0.6.12";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-A92QvLIVQb1OtLATY35PG1+USIHEbMbktnpgWeNw4/E=";
+  src = fetchFromGitHub {
+     owner = "jmcantrell";
+     repo = "python-dateutils";
+     rev = "v0.6.12";
+     sha256 = "1qa48j7v23c65v8hxpjvi6a8qm08n8pj7g1m992r0qbvnyjx073z";
   };
 
   propagatedBuildInputs = [
