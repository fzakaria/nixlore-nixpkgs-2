From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] python3Packages.exceptiongroup: Disable tests on python310
Date: Sun, 25 Dec 2022 21:13:52 +0000
Message-ID: <207737.patch.6eef41f4c171@nixpkgs.nixlore.dev>
In-Reply-To: <207737@nixpkgs.nixlore.dev>
References: <207737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207737/commits/6eef41f4c171b2ef9c28238f78ea8169f749b8f7
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since pytest now requires exceptiongroup we can't use it to test the
package, because it causes an infinite recursion.
---
 pkgs/development/python-modules/exceptiongroup/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/exceptiongroup/default.nix b/pkgs/development/python-modules/exceptiongroup/default.nix
index 865e14f8e506..54139f48a669 100644
--- a/pkgs/development/python-modules/exceptiongroup/default.nix
+++ b/pkgs/development/python-modules/exceptiongroup/default.nix
@@ -4,6 +4,7 @@
 , flit-scm
 , pytestCheckHook
 , pythonOlder
+, pythonAtLeast
 }:
 
 buildPythonPackage rec {
@@ -26,6 +27,8 @@ buildPythonPackage rec {
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
+  doCheck = pythonAtLeast "3.11"; # infinite recursion with pytest
+
   checkInputs = [
     pytestCheckHook
   ];
