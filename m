From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.dnachisel: add format
Date: Sun, 11 Jun 2023 12:56:58 +0000
Message-ID: <237192.patch.e85f0c7cf6f7@nixpkgs.nixlore.dev>
In-Reply-To: <237192@nixpkgs.nixlore.dev>
References: <237192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237192/commits/e85f0c7cf6f7319a91674f11fccbbc9a8d5ca30f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 pkgs/development/python-modules/dnachisel/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dnachisel/default.nix b/pkgs/development/python-modules/dnachisel/default.nix
index 697051337b84..5a70ae1c16df 100644
--- a/pkgs/development/python-modules/dnachisel/default.nix
+++ b/pkgs/development/python-modules/dnachisel/default.nix
@@ -7,6 +7,7 @@
 , numpy
 , proglog
 , pytestCheckHook
+, pythonOlder
 , python-codon-tables
 , primer3
 , genome-collector
@@ -16,6 +17,9 @@
 buildPythonPackage rec {
   pname = "dnachisel";
   version = "3.2.11";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "Edinburgh-Genome-Foundry";
