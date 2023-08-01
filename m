From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3.pkgs.dbus-fast: add build dependencies
Date: Tue, 01 Aug 2023 09:33:44 +0000
Message-ID: <246529.patch.7606002bd58c@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/7606002bd58ccea79163046165e293f28f36db5a
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbus-fast/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
index 58551be4de1f..7fee0c880d3d 100644
--- a/pkgs/development/python-modules/dbus-fast/default.nix
+++ b/pkgs/development/python-modules/dbus-fast/default.nix
@@ -1,12 +1,14 @@
 { lib
 , async-timeout
 , buildPythonPackage
+, cython
 , fetchFromGitHub
 , poetry-core
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
 , setuptools
+, wheel
 }:
 
 buildPythonPackage rec {
@@ -24,8 +26,10 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
+    cython
     poetry-core
     setuptools
+    wheel
   ];
 
   propagatedBuildInputs = [
