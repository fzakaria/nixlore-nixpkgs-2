From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jaraco-net: fix test on darwin
Date: Sun, 21 May 2023 07:38:57 +0000
Message-ID: <233169.patch.73c9413daf08@nixpkgs.nixlore.dev>
In-Reply-To: <233169@nixpkgs.nixlore.dev>
References: <233169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233169/commits/73c9413daf08cc981141425b54632927c9bdef2d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaraco-net/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/jaraco-net/default.nix b/pkgs/development/python-modules/jaraco-net/default.nix
index 164b46dd4f7f..86a8c63e19ad 100644
--- a/pkgs/development/python-modules/jaraco-net/default.nix
+++ b/pkgs/development/python-modules/jaraco-net/default.nix
@@ -26,6 +26,7 @@
 , importlib-resources
 , pyparsing
 , requests-mock
+, nettools
 }:
 
 buildPythonPackage rec {
@@ -78,6 +79,8 @@ buildPythonPackage rec {
     importlib-resources
     pyparsing
     requests-mock
+  ] ++ lib.optionals stdenv.isDarwin [
+    nettools
   ];
 
   disabledTestPaths = [
