From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python3.pkgs.bluetooth-data-tools: add build dependencies
Date: Tue, 01 Aug 2023 09:33:29 +0000
Message-ID: <246529.patch.1da66b08d5ad@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/1da66b08d5adcf5d124a4c7e94932535fad87056
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bluetooth-data-tools/default.nix           | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/bluetooth-data-tools/default.nix b/pkgs/development/python-modules/bluetooth-data-tools/default.nix
index 918cba4f54b1..ede30f3ae4fb 100644
--- a/pkgs/development/python-modules/bluetooth-data-tools/default.nix
+++ b/pkgs/development/python-modules/bluetooth-data-tools/default.nix
@@ -1,10 +1,12 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, cython
 , poetry-core
 , pytestCheckHook
 , pythonOlder
 , setuptools
+, wheel
 }:
 
 buildPythonPackage rec {
@@ -22,8 +24,10 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
+    cython
     poetry-core
     setuptools
+    wheel
   ];
 
   nativeCheckInputs = [
