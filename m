From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python2Packages.sseclient: disable tests
Date: Sat, 17 Oct 2020 00:53:31 +0000
Message-ID: <100781.patch.a55c25632992@nixpkgs.nixlore.dev>
In-Reply-To: <100781@nixpkgs.nixlore.dev>
References: <100781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100781/commits/a55c25632992b0bc8cabe0baf7b996454fb25d92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sseclient/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sseclient/default.nix b/pkgs/development/python-modules/sseclient/default.nix
index b446aa808b49..ebc6435bc794 100644
--- a/pkgs/development/python-modules/sseclient/default.nix
+++ b/pkgs/development/python-modules/sseclient/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi
+{ stdenv, buildPythonPackage, fetchPypi, isPy27
 , requests, six
 , backports_unittest-mock, pytestCheckHook, pytestrunner }:
 
@@ -13,6 +13,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ requests six ];
 
+  # some tests use python3 strings
+  doCheck = !isPy27;
   checkInputs = [ backports_unittest-mock pytestCheckHook pytestrunner ];
 
   # tries to open connection to wikipedia
