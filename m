From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python310Packages.py_stringmatching: disable on older Python releases
Date: Fri, 03 Mar 2023 15:37:13 +0000
Message-ID: <219375.patch.df3053556ab8@nixpkgs.nixlore.dev>
In-Reply-To: <219375@nixpkgs.nixlore.dev>
References: <219375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219375/commits/df3053556ab8a1b3b4fa92351ccb2974d1ae2147
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py_stringmatching/default.nix          | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py_stringmatching/default.nix b/pkgs/development/python-modules/py_stringmatching/default.nix
index c9384b9ac79c..42f4b8eb9ab3 100644
--- a/pkgs/development/python-modules/py_stringmatching/default.nix
+++ b/pkgs/development/python-modules/py_stringmatching/default.nix
@@ -1,14 +1,18 @@
 { lib
 , buildPythonPackage
+, fetchPypi
+, nose
 , numpy
+, pythonOlder
 , six
-, nose
-, fetchPypi
 }:
 
 buildPythonPackage rec {
   pname = "py_stringmatching";
   version = "0.4.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
