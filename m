From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python312.pkgs.capstone_4: mark as broken
Date: Wed, 26 Jul 2023 12:11:56 +0000
Message-ID: <245527.patch.4479cc7cff3d@nixpkgs.nixlore.dev>
In-Reply-To: <245527@nixpkgs.nixlore.dev>
References: <245527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245527/commits/4479cc7cff3dfe6b71f5cc4b7f5ee362f0b2cf11
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/capstone/4.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/capstone/4.nix b/pkgs/development/python-modules/capstone/4.nix
index 3c1898949188..7c79cfe81942 100644
--- a/pkgs/development/python-modules/capstone/4.nix
+++ b/pkgs/development/python-modules/capstone/4.nix
@@ -3,9 +3,10 @@
 , capstone_4
 , stdenv
 , setuptools
+, pythonAtLeast
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "capstone";
   inherit (capstone_4) version src;
 
@@ -34,5 +35,6 @@ buildPythonPackage rec {
     license = licenses.bsdOriginal;
     description = "Python bindings for Capstone disassembly engine";
     maintainers = with maintainers; [ bennofs ris ];
+    broken = pythonAtLeast "3.12"; # uses distutils
   };
 }
