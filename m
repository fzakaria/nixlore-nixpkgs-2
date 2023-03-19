From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.types-redis: fix build
Date: Sun, 19 Mar 2023 08:18:32 +0000
Message-ID: <221974.patch.524715f17bc6@nixpkgs.nixlore.dev>
In-Reply-To: <221974@nixpkgs.nixlore.dev>
References: <221974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221974/commits/524715f17bc61c6960a1801e8f3b2a0b2e177dad
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add pyopenssl as propagatedBuildInput

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/types-redis/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/types-redis/default.nix b/pkgs/development/python-modules/types-redis/default.nix
index bd4ce4a150e6..cd9e8ba52c32 100644
--- a/pkgs/development/python-modules/types-redis/default.nix
+++ b/pkgs/development/python-modules/types-redis/default.nix
@@ -1,6 +1,8 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, cryptography
+, types-pyopenssl
 }:
 
 buildPythonPackage rec {
@@ -13,6 +15,11 @@ buildPythonPackage rec {
     hash = "sha256-dmAXh1TWCkz6z1sz7gY6oGJTEXkcYgdc2TYTZiej978=";
   };
 
+  propagatedBuildInputs = [
+    cryptography
+    types-pyopenssl
+  ];
+
   # Module doesn't have tests
   doCheck = false;
 
