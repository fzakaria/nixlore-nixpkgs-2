From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.tld: 0.12.7 -> 0.13
Date: Mon, 27 Feb 2023 23:04:04 +0000
Message-ID: <218698.patch.5e98938f2bf3@nixpkgs.nixlore.dev>
In-Reply-To: <218698@nixpkgs.nixlore.dev>
References: <218698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218698/commits/5e98938f2bf3642d0fe6ef2245c9614993374087
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/barseghyanartur/tld/blob/0.13/CHANGELOG.rst
---
 pkgs/development/python-modules/tld/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tld/default.nix b/pkgs/development/python-modules/tld/default.nix
index 2166be051172..2a44225eca63 100644
--- a/pkgs/development/python-modules/tld/default.nix
+++ b/pkgs/development/python-modules/tld/default.nix
@@ -9,16 +9,20 @@
 
 buildPythonPackage rec {
   pname = "tld";
-  version = "0.12.7";
+  version = "0.13";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-tvdynhnODrx3ugpltw1iE665UsAf9gXhKZquX7diHF4=";
+    hash = "sha256-k93l4cBL3xhEl26uRAcGN50h9KsjW3PAXXSD4HT7Vik=";
   };
 
+  postPatch = ''
+    sed -i "/--cov/d" pytest.ini
+  '';
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
