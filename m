From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyfakefs: 4.3.3 -> 4.4.0
Date: Sat, 13 Feb 2021 19:16:12 +0000
Message-ID: <113028.patch.a57e9805d2d7@nixpkgs.nixlore.dev>
In-Reply-To: <113028@nixpkgs.nixlore.dev>
References: <113028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113028/commits/a57e9805d2d7e59f75cdbe46662e2891a3506ea2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfakefs/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyfakefs/default.nix b/pkgs/development/python-modules/pyfakefs/default.nix
index 8ba9b3fc46fc..0c8bf6f4f548 100644
--- a/pkgs/development/python-modules/pyfakefs/default.nix
+++ b/pkgs/development/python-modules/pyfakefs/default.nix
@@ -7,13 +7,13 @@
 }:
 
 buildPythonPackage rec {
-  version = "4.3.3";
+  version = "4.4.0";
   pname = "pyfakefs";
   disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-/7KrJkoLg69Uii2wxQl5jiCDYd85YBuomK5lzs+1nLs=";
+    sha256 = "0k69n9cq8vl33ffyahjr0pjih7m957ih993xd4gkax1a1qz8cb88";
   };
 
   postPatch = ''
@@ -30,8 +30,10 @@ buildPythonPackage rec {
   '');
 
   checkInputs = [ pytestCheckHook ];
+
   # https://github.com/jmcgeheeiv/pyfakefs/issues/581 (OSError: [Errno 9] Bad file descriptor)
   disabledTests = [ "test_open_existing_pipe" ];
+
   pythonImportsCheck = [ "pyfakefs" ];
 
   meta = with lib; {
