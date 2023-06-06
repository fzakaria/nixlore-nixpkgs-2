From: "mzabani" <mzabani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.stopit: added setuptools dependency (#234224)
Date: Tue, 06 Jun 2023 21:16:42 +0000
Message-ID: <236361.patch.0827d3297693@nixpkgs.nixlore.dev>
In-Reply-To: <236361@nixpkgs.nixlore.dev>
References: <236361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236361/commits/0827d32976933f03f1cb462a20462acae47003e1
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dd6d95536c97aa40d139f69e47a3854ef76c76f5)
---
 pkgs/development/python-modules/stopit/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/stopit/default.nix b/pkgs/development/python-modules/stopit/default.nix
index 66f7aadf236c..7fdb46764e6b 100644
--- a/pkgs/development/python-modules/stopit/default.nix
+++ b/pkgs/development/python-modules/stopit/default.nix
@@ -1,6 +1,8 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, setuptools
+
 }:
 
 buildPythonPackage rec {
@@ -15,6 +17,10 @@ buildPythonPackage rec {
     hash = "sha256-uXJUA70JOGWT2NmS6S7fPrTWAJZ0mZ/hICahIUzjfbw=";
   };
 
+  propagatedBuildInputs = [
+    setuptools # for pkg_resources
+  ];
+
   pythonImportsCheck = [ "stopit" ];
 
   meta = with lib; {
