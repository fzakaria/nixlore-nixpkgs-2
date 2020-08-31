From: "Alex Whitt" <alex.joseph.whitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] robot-framework: Add optional dependencies
Date: Mon, 31 Aug 2020 21:10:27 +0000
Message-ID: <96873.patch.b7bf2d51bef6@nixpkgs.nixlore.dev>
In-Reply-To: <96873@nixpkgs.nixlore.dev>
References: <96873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96873/commits/b7bf2d51bef60a1e9d8d8eb6ed81adba837c18fd
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/robotframework/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
index 449af6d08905..ddbef5136e2c 100644
--- a/pkgs/development/python-modules/robotframework/default.nix
+++ b/pkgs/development/python-modules/robotframework/default.nix
@@ -1,4 +1,6 @@
-{ lib, fetchFromGitHub, buildPythonPackage, jsonschema }:
+{ lib, fetchFromGitHub, buildPythonPackage,
+  tkinter, xmlschema, docutils, pygments, pyyaml, enum34, enum-compat, pillow, lxml, jsonschema,
+  python }:
 
 buildPythonPackage rec {
   pname = "robotframework";
@@ -11,6 +13,8 @@ buildPythonPackage rec {
     sha256 = "1wqz7szbq2g3kkm7frwik4jb5m7517306sz8nxx8hxaw4n6y1i5d";
   };
 
+  propagatedBuildInputs = [ tkinter xmlschema docutils pygments pyyaml enum34 enum-compat pillow lxml ];
+
   checkInputs = [ jsonschema ];
 
   checkPhase = ''
