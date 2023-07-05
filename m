From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] python311Packages.aioesphomeapi: 13.9.0 -> 15.1.1 (#236811)
Date: Wed, 05 Jul 2023 21:31:16 +0000
Message-ID: <241773.patch.c682323f7989@nixpkgs.nixlore.dev>
In-Reply-To: <241773@nixpkgs.nixlore.dev>
References: <241773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241773/commits/c682323f798995528086649719f8ca4f88348707
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* python311Packages.aioesphomeapi: 13.9.0 -> 15.1.1

Diff:
  - https://github.com/esphome/aioesphomeapi/compare/refs/tags/v13.9.0...v15.1.1

Changelog:
  - https://github.com/esphome/aioesphomeapi/releases/tag/v14.0.0
  - https://github.com/esphome/aioesphomeapi/releases/tag/v14.1.0
  - https://github.com/esphome/aioesphomeapi/releases/tag/v14.1.1
  - https://github.com/esphome/aioesphomeapi/releases/tag/v15.0.0
  - https://github.com/esphome/aioesphomeapi/releases/tag/v15.0.1
  - https://github.com/esphome/aioesphomeapi/releases/tag/v15.1.0
  - https://github.com/esphome/aioesphomeapi/releases/tag/v15.1.1
---
 pkgs/development/python-modules/aioesphomeapi/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index 64ad7567f6bd..e325d5b541ba 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , async-timeout
+, chacha20poly1305-reuseable
 , mock
 , noiseprotocol
 , protobuf
@@ -13,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "aioesphomeapi";
-  version = "13.9.0";
+  version = "15.1.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -22,11 +23,12 @@ buildPythonPackage rec {
     owner = "esphome";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-RjLzOl8Cb6Vrq+75SvBntAmmiK70i3o2rED7Smnpiws=";
+    hash = "sha256-pdG/yfrGWMu85WXA7CXrmK2FXc+x3e/RNPXCWIEn8n8=";
   };
 
   propagatedBuildInputs = [
     async-timeout
+    chacha20poly1305-reuseable
     noiseprotocol
     protobuf
     zeroconf
