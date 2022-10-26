From: "Markus Wamser" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bundlewrap: apply review from SuperSandro2000
Date: Wed, 26 Oct 2022 13:01:24 +0000
Message-ID: <197904.patch.21a214fa9e8c@nixpkgs.nixlore.dev>
In-Reply-To: <197904@nixpkgs.nixlore.dev>
References: <197904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197904/commits/21a214fa9e8c2e1809e4d04f34d9c16e9d078c36
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bundlewrap/default.nix       | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/bundlewrap/default.nix b/pkgs/development/python-modules/bundlewrap/default.nix
index dcae94cbaf99..9886a53eb3dc 100644
--- a/pkgs/development/python-modules/bundlewrap/default.nix
+++ b/pkgs/development/python-modules/bundlewrap/default.nix
@@ -13,6 +13,7 @@
 , setuptools
 , tomlkit
 , librouteros
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -24,28 +25,28 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "bundlewrap";
     repo = "bundlewrap";
-    rev = "${version}";
+    rev = version;
     sha256 = "sha256-O31lh43VyaFnd/IUkx44wsgxkWubZKzjsKXzHwcGox0";
   };
 
+  nativeBuildInputs = [ setuptools ];
   propagatedBuildInputs = [
-    cryptography jinja2 Mako passlib pyyaml requests setuptools tomlkit librouteros
+    cryptography jinja2 Mako passlib pyyaml requests tomlkit librouteros
   ] ++ lib.optional (pythonOlder "3.11") [ rtoml ];
 
-  pythonImportsCheck = [ pname ];
+  pythonImportsCheck = [ "bundlewrap" ];
 
-  checkInputs = [ pytest ];
+  checkInputs = [ pytestCheckHook ];
 
-  checkPhase = ''
+  pytestFlagsArray = [
     # only unit tests as integration tests need a OpenSSH client/server setup
-    py.test tests/unit
-  '';
+    "tests/unit"
+  ];
 
   meta = with lib; {
     homepage = "https://bundlewrap.org/";
     description = "Easy, Concise and Decentralized Config management with Python";
     license = [ licenses.gpl3 ] ;
     maintainers = with maintainers; [ wamserma ];
-    platforms = platforms.linux ++ platforms.darwin;
   };
 }
