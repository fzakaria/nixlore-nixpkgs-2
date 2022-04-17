From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zulip: 0.8.1 -> 0.8.2
Date: Sun, 17 Apr 2022 18:06:51 +0000
Message-ID: <169086.patch.966aab323cc3@nixpkgs.nixlore.dev>
In-Reply-To: <169086@nixpkgs.nixlore.dev>
References: <169086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169086/commits/966aab323cc3be2071ab4c5e4eafe347aa5a9820
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zulip/default.nix          | 20 ++++++-------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/zulip/default.nix b/pkgs/development/python-modules/zulip/default.nix
index 55f2180ebf44..fc0a49687e34 100644
--- a/pkgs/development/python-modules/zulip/default.nix
+++ b/pkgs/development/python-modules/zulip/default.nix
@@ -1,28 +1,27 @@
 { lib
 , buildPythonPackage
-, isPy3k
+, pythonOlder
 , fetchFromGitHub
 , requests
 , matrix-client
 , distro
 , click
-, cryptography
-, pyopenssl
+, typing-extensions
 , pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "zulip";
-  version = "0.8.1";
+  version = "0.8.2";
 
-  disabled = !isPy3k;
+  disabled = pythonOlder "3.6";
 
   # no sdist on PyPI
   src = fetchFromGitHub {
     owner = "zulip";
     repo = "python-zulip-api";
     rev = version;
-    sha256 = "sha256-vYeZEz8nuZYL1stHLa595IbhyNbqqxH4mx7ISbqRAlA=";
+    hash = "sha256-Z5WrV/RDQwdKUBF86M5/xWhXn3fGNqJtqO5PTd7s5ME=";
   };
   sourceRoot = "${src.name}/zulip";
 
@@ -31,20 +30,13 @@ buildPythonPackage rec {
     matrix-client
     distro
     click
-
-    # from requests[security]
-    cryptography
-    pyopenssl
+    typing-extensions
   ];
 
   checkInputs = [
     pytestCheckHook
   ];
 
-  preCheck = ''
-    export COLUMNS=80
-  '';
-
   pythonImportsCheck = [ "zulip" ];
 
   meta = with lib; {
