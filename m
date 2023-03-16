From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pyblackbird: disable on unsupported Python releases
Date: Thu, 16 Mar 2023 10:31:26 +0000
Message-ID: <221463.patch.a81427641ee2@nixpkgs.nixlore.dev>
In-Reply-To: <221463@nixpkgs.nixlore.dev>
References: <221463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221463/commits/a81427641ee2ad591c92dcede5d430c3bb43ec43
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyblackbird/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pyblackbird/default.nix b/pkgs/development/python-modules/pyblackbird/default.nix
index 0794bcc51d4e..e710ccb21480 100644
--- a/pkgs/development/python-modules/pyblackbird/default.nix
+++ b/pkgs/development/python-modules/pyblackbird/default.nix
@@ -3,11 +3,15 @@
 , fetchFromGitHub
 , pyserial
 , pyserial-asyncio
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pyblackbird";
   version = "0.6";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "koolsb";
