From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.build: 0.1.0 -> 0.3.0
Date: Wed, 03 Mar 2021 10:12:59 +0000
Message-ID: <114970.patch.7f353acd6699@nixpkgs.nixlore.dev>
In-Reply-To: <114970@nixpkgs.nixlore.dev>
References: <114970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114970/commits/7f353acd669973efa442a21be9285cc890e0d21d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/check-manifest/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/check-manifest/default.nix b/pkgs/development/python-modules/check-manifest/default.nix
index 95bb9660d4cf..42b903db7dee 100644
--- a/pkgs/development/python-modules/check-manifest/default.nix
+++ b/pkgs/development/python-modules/check-manifest/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, pep517, toml, mock, breezy, git, build }:
+{ lib, buildPythonPackage, fetchPypi, pep517, toml, mock, breezy, git, build, pytestCheckHook }:
 
 buildPythonPackage rec {
   pname = "check-manifest";
@@ -16,7 +16,10 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ build pep517 toml ];
 
-  checkInputs = [ mock breezy git ];
+  checkInputs = [ mock breezy git pytestCheckHook ];
+
+  pythonImportsCheck = [ "check_manifest" ];
+
 
   meta = with lib; {
     homepage = "https://github.com/mgedmin/check-manifest";
