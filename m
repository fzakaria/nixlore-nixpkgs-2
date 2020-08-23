From: "Yevhen Shymotyuk" <fly1ngdream@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Substitute checkInputs with pythonImportsCheck
Date: Sun, 23 Aug 2020 20:15:23 +0000
Message-ID: <96114.patch.57dc14d3fad4@nixpkgs.nixlore.dev>
In-Reply-To: <96114@nixpkgs.nixlore.dev>
References: <96114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96114/commits/57dc14d3fad40d34f88dd9ee71349f52a0b44837
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/userpath/default.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/userpath/default.nix b/pkgs/development/python-modules/userpath/default.nix
index 19171dc7a3b0..e9653a4b2a8a 100644
--- a/pkgs/development/python-modules/userpath/default.nix
+++ b/pkgs/development/python-modules/userpath/default.nix
@@ -3,9 +3,6 @@
 , fetchPypi
 , click
 , distro
-, tox
-, pytest
-, coverage
 }:
 
 buildPythonPackage rec {
@@ -19,15 +16,9 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ click distro ];
 
-  checkInputs = [ tox pytest coverage ];
-
-  # We should skip tox dependencies installation to run tests but
-  # tox doesn't have such an option yet (https://github.com/tox-dev/tox/issues/410)
   doCheck = false;
 
-  checkPhase = ''
-    tox
-  '';
+  pythonImportsCheck = [ "click" "userpath" ];
 
   meta = with lib; {
     description = "Cross-platform tool for adding locations to the user PATH";
