From: "Jack Michaud" <jack@lomz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: mypy-protobuf: 1.23 -> 2.4
Date: Mon, 29 Mar 2021 19:45:07 +0000
Message-ID: <117971.patch.ab3dd3dbc2c1@nixpkgs.nixlore.dev>
In-Reply-To: <117971@nixpkgs.nixlore.dev>
References: <117971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117971/commits/ab3dd3dbc2c1a11f13077d40cc34d38fdae0305e
X-GitHub-Login: jack-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BREAKING CHANGE: Dropping compatibility with python <= 3.5
https://github.com/dropbox/mypy-protobuf/blob/master/CHANGELOG.md
---
 pkgs/development/python-modules/mypy-protobuf/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-protobuf/default.nix b/pkgs/development/python-modules/mypy-protobuf/default.nix
index 69178edb6919..6c6ea7b7b1c9 100644
--- a/pkgs/development/python-modules/mypy-protobuf/default.nix
+++ b/pkgs/development/python-modules/mypy-protobuf/default.nix
@@ -1,12 +1,14 @@
-{ lib, fetchPypi, buildPythonApplication, protobuf }:
+{ lib, fetchPypi, buildPythonApplication, protobuf, pythonOlder }:
 
 buildPythonApplication rec {
   pname = "mypy-protobuf";
-  version = "1.23";
+  version = "2.4";
+
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "cf79c77e828a2de9bdc74b43ad4abd4c2a3a30f0471b46e9b4e01b9877f166fb";
+    sha256 = "77e10c476cdd3ee14535c2357e64deac6b1a69f33eb500d795b064acda48c66f";
   };
 
   propagatedBuildInputs = [ protobuf ];
