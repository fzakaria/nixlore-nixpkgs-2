From: =?utf-8?q?Sebastian_Reu=C3=9Fe?= <seb@schattenkopie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xdis: ensure tests target the current Python version
Date: Wed, 16 Nov 2022 07:54:28 +0000
Message-ID: <201462.patch.af6822c3a052@nixpkgs.nixlore.dev>
In-Reply-To: <201462@nixpkgs.nixlore.dev>
References: <201462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201462/commits/af6822c3a052f1052f007b17bb1f9a60a646a56d
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #199919
---
 pkgs/development/python-modules/xdis/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
index 5039dc242f03..15a08d026717 100644
--- a/pkgs/development/python-modules/xdis/default.nix
+++ b/pkgs/development/python-modules/xdis/default.nix
@@ -4,6 +4,7 @@
 , fetchFromGitHub
 , fetchpatch
 , pytestCheckHook
+, python
 , pythonOlder
 , six
 }:
@@ -25,7 +26,7 @@ buildPythonPackage rec {
   postPatch = ''
     # Our Python release is not in the test matrix
     substituteInPlace xdis/magics.py \
-      --replace "3.10.4" "3.10.5 3.10.6"
+      --replace "3.10.4" "${python.version}"
   '';
 
   propagatedBuildInputs = [
