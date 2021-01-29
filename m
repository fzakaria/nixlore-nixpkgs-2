From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.hwi: reintroduce dropped dependencies
Date: Fri, 29 Jan 2021 17:42:57 +0000
Message-ID: <111183.patch.529e80db911b@nixpkgs.nixlore.dev>
In-Reply-To: <111183@nixpkgs.nixlore.dev>
References: <111183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111183/commits/529e80db911b5cafd270aaa0d326a9ea937043ea
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

partial revert of 863d89b767c4de7d6a87b77a2b13d74177b2f201
---
 pkgs/development/python-modules/hwi/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/hwi/default.nix b/pkgs/development/python-modules/hwi/default.nix
index 7c34235a190b..d3b7d5c85666 100644
--- a/pkgs/development/python-modules/hwi/default.nix
+++ b/pkgs/development/python-modules/hwi/default.nix
@@ -2,11 +2,14 @@
 , buildPythonPackage
 , fetchFromGitHub
 , bitbox02
+, btchip
+, ckcc-protocol
 , ecdsa
 , hidapi
 , libusb1
 , mnemonic
 , pyaes
+, trezor
 , pythonAtLeast
 }:
 
@@ -31,11 +34,14 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     bitbox02
+    btchip
+    ckcc-protocol
     ecdsa
     hidapi
     libusb1
     mnemonic
     pyaes
+    trezor
   ];
 
   # tests require to clone quite a few firmwares
