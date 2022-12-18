From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.ldapdomaindump: disable on older Python releases
Date: Sun, 18 Dec 2022 19:38:15 +0000
Message-ID: <206741.patch.dead30a9e165@nixpkgs.nixlore.dev>
In-Reply-To: <206741@nixpkgs.nixlore.dev>
References: <206741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206741/commits/dead30a9e165349461b3f76e8cc1dc2b240f44c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ldapdomaindump/default.nix | 26 ++++++++++++++++---
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ldapdomaindump/default.nix b/pkgs/development/python-modules/ldapdomaindump/default.nix
index c19ce7010c51..a7e8a5de4a65 100644
--- a/pkgs/development/python-modules/ldapdomaindump/default.nix
+++ b/pkgs/development/python-modules/ldapdomaindump/default.nix
@@ -1,23 +1,41 @@
-{ lib, buildPythonPackage, fetchPypi, dnspython, future, ldap3 }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, dnspython
+, future
+, ldap3
+, pythonOlder
+}:
 
 buildPythonPackage rec {
   pname = "ldapdomaindump";
   version = "0.9.4";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-mdzaFwUKllSZZuU7yJ5x2mcAlNU9lUKzsNAZfQNeb1I=";
+    hash = "sha256-mdzaFwUKllSZZuU7yJ5x2mcAlNU9lUKzsNAZfQNeb1I=";
   };
 
-  propagatedBuildInputs = [ dnspython future ldap3 ];
+  propagatedBuildInputs = [
+    dnspython
+    future
+    ldap3
+  ];
 
   # requires ldap server
   doCheck = false;
-  pythonImportsCheck = [ "ldapdomaindump" ];
+
+  pythonImportsCheck = [
+    "ldapdomaindump"
+  ];
 
   meta = with lib; {
     description = "Active Directory information dumper via LDAP";
     homepage = "https://github.com/dirkjanm/ldapdomaindump/";
+    changelog = "https://github.com/dirkjanm/ldapdomaindump/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ SuperSandro2000 ];
   };
