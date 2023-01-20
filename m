From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cryptg: fix build on darwin
Date: Fri, 20 Jan 2023 06:18:15 +0000
Message-ID: <211729.patch.b3bf6dc11212@nixpkgs.nixlore.dev>
In-Reply-To: <211729@nixpkgs.nixlore.dev>
References: <211729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211729/commits/b3bf6dc11212f56e9ad5bd6ab73f9ae940620e37
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cryptg/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/cryptg/default.nix b/pkgs/development/python-modules/cryptg/default.nix
index 3d321a0a41c2..ab5996351996 100644
--- a/pkgs/development/python-modules/cryptg/default.nix
+++ b/pkgs/development/python-modules/cryptg/default.nix
@@ -1,9 +1,11 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
 , rustPlatform
 , setuptools-rust
+, libiconv
 }:
 
 buildPythonPackage rec {
@@ -32,6 +34,10 @@ buildPythonPackage rec {
     rust.cargo
   ];
 
+  buildInputs = lib.optionals stdenv.isDarwin [
+    libiconv
+  ];
+
   # has no tests
   doCheck = false;
 
