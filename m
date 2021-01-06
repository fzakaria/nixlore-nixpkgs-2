From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python3Packages.python-socketio: enable tests
Date: Wed, 06 Jan 2021 08:23:31 +0000
Message-ID: <108566.patch.8e586c90a84b@nixpkgs.nixlore.dev>
In-Reply-To: <108566@nixpkgs.nixlore.dev>
References: <108566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108566/commits/8e586c90a84b26d0f0c3178753b1ed1a7d9074b1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-socketio/default.nix       | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-socketio/default.nix b/pkgs/development/python-modules/python-socketio/default.nix
index 3ab8a8923dcc..c46b02c16b9c 100644
--- a/pkgs/development/python-modules/python-socketio/default.nix
+++ b/pkgs/development/python-modules/python-socketio/default.nix
@@ -1,9 +1,10 @@
 { lib
+, bidict
 , buildPythonPackage
 , fetchFromGitHub
-, bidict
-, python-engineio
 , mock
+, pytestCheckHook
+, python-engineio
 }:
 
 buildPythonPackage rec {
@@ -22,9 +23,10 @@ buildPythonPackage rec {
     python-engineio
   ];
 
-  checkInputs = [ mock ];
-  # tests only on github, but latest github release not tagged
-  doCheck = false;
+  checkInputs = [
+    mock
+    pytestCheckHook
+  ];
 
   meta = with lib; {
     description = "Socket.IO server";
