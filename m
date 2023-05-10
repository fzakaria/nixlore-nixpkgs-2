From: =?utf-8?q?Micha=C5=82_Mieszczak?= <michal@mieszczak.com.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cirq-core: Disable on python 3.11
Date: Wed, 10 May 2023 21:55:28 +0000
Message-ID: <231175.patch.ce9d0bd48edc@nixpkgs.nixlore.dev>
In-Reply-To: <231175@nixpkgs.nixlore.dev>
References: <231175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231175/commits/ce9d0bd48edc0a544531460019773211c21eb157
X-GitHub-Login: LongerHV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cirq-core/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cirq-core/default.nix b/pkgs/development/python-modules/cirq-core/default.nix
index 9bc81a09960c..4c69172fdd4c 100644
--- a/pkgs/development/python-modules/cirq-core/default.nix
+++ b/pkgs/development/python-modules/cirq-core/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , buildPythonPackage
+, pythonAtLeast
 , pythonOlder
 , fetchFromGitHub
 , fetchpatch
@@ -34,7 +35,8 @@ buildPythonPackage rec {
   version = "1.1.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
+  # Upstream package is broken on Python 3.11 https://github.com/quantumlib/Cirq/issues/6018
+  disabled = pythonOlder "3.7" || pythonAtLeast "3.11";
 
   src = fetchFromGitHub {
     owner = "quantumlib";
