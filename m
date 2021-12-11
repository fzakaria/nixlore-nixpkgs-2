From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3.pkgs.cfgv: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:32 +0000
Message-ID: <150251.patch.bbe35133af4d@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/bbe35133af4d8faa5ea339b95619ff0540ec4912
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/cfgv/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cfgv/default.nix b/pkgs/development/python-modules/cfgv/default.nix
index c7b074089a68..7cb1565eab50 100644
--- a/pkgs/development/python-modules/cfgv/default.nix
+++ b/pkgs/development/python-modules/cfgv/default.nix
@@ -1,13 +1,15 @@
-{ lib, buildPythonPackage, fetchPypi, isPy27, six }:
+{ lib, buildPythonPackage, fetchFromGitHub, isPy27, six }:
 
 buildPythonPackage rec {
   pname = "cfgv";
   version = "3.3.1";
   disabled = isPy27;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "f5a830efb9ce7a445376bb66ec94c638a9787422f96264c98edc6bdeed8ab736";
+  src = fetchFromGitHub {
+     owner = "asottile";
+     repo = "cfgv";
+     rev = "v3.3.1";
+     sha256 = "1pci97cmn3v45sfch9s3lshidrl0309ls9byidic0l8drkwnkwcj";
   };
 
   propagatedBuildInputs = [ six ];
