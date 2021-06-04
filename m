From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.telethon: 1.17.5 -> 1.21.1
Date: Fri, 04 Jun 2021 22:31:55 +0000
Message-ID: <125742.patch.e3abc368ec50@nixpkgs.nixlore.dev>
In-Reply-To: <125742@nixpkgs.nixlore.dev>
References: <125742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125742/commits/e3abc368ec50d31200f4f4e2cefd2f4c09c2f0b3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/telethon/default.nix       | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/telethon/default.nix b/pkgs/development/python-modules/telethon/default.nix
index dbf0f26c3a3f..392d1125cf74 100644
--- a/pkgs/development/python-modules/telethon/default.nix
+++ b/pkgs/development/python-modules/telethon/default.nix
@@ -1,13 +1,22 @@
-{ lib, buildPythonPackage, fetchPypi, openssl, async_generator, rsa, pyaes, pythonOlder }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, openssl
+, async_generator
+, rsa
+, pyaes
+, pythonOlder
+}:
 
 buildPythonPackage rec {
   pname = "telethon";
-  version = "1.17.5";
+  version = "1.21.1";
+  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit version;
     pname = "Telethon";
-    sha256 = "1v1rgr030z8s1ldv5lm1811znyd568c22pmlrzzf3ls972xk514m";
+    sha256 = "sha256-mTyDfvdFrd+XKifXv7oM5Riihj0aUOBzclW3ZNI+DvI=";
   };
 
   patchPhase = ''
@@ -23,11 +32,11 @@ buildPythonPackage rec {
   # No tests available
   doCheck = false;
 
-  disabled = pythonOlder "3.5";
+  pythonImportsCheck = [ "telethon" ];
 
   meta = with lib; {
     homepage = "https://github.com/LonamiWebs/Telethon";
-    description = "Full-featured Telegram client library for Python 3";
+    description = "Full-featured Telegram client library for Python";
     license = licenses.mit;
     maintainers = with maintainers; [ nyanloutre ];
   };
