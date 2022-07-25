From: "Simon Bruder" <simon@sbruder.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.viv-utils: add flirt feature
Date: Mon, 25 Jul 2022 12:57:06 +0000
Message-ID: <182814.patch.2a12c578f443@nixpkgs.nixlore.dev>
In-Reply-To: <182814@nixpkgs.nixlore.dev>
References: <182814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182814/commits/2a12c578f44331c6c8a2321bb8c255c6b72237b8
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/viv-utils/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/viv-utils/default.nix b/pkgs/development/python-modules/viv-utils/default.nix
index d4d2f408a5a0..6b86123ade75 100644
--- a/pkgs/development/python-modules/viv-utils/default.nix
+++ b/pkgs/development/python-modules/viv-utils/default.nix
@@ -8,6 +8,7 @@
 , vivisect
 , pytest-sugar
 , pytestCheckHook
+, python-flirt
 }:
 buildPythonPackage rec {
   pname = "viv-utils";
@@ -38,6 +39,14 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  passthru = {
+    optional-dependencies = {
+      flirt = [
+        python-flirt
+      ];
+    };
+  };
+
   meta = with lib; {
     description = "Utilities for working with vivisect";
     homepage = "https://github.com/williballenthin/viv-utils";
