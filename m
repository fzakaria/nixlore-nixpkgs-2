From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python311Packages.hdfs: add format
Date: Tue, 30 May 2023 22:15:52 +0000
Message-ID: <235074.patch.e7fdd5e9a83a@nixpkgs.nixlore.dev>
In-Reply-To: <235074@nixpkgs.nixlore.dev>
References: <235074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235074/commits/e7fdd5e9a83a5edca4925464525c6237b8be112a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 pkgs/development/python-modules/hdfs/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/hdfs/default.nix b/pkgs/development/python-modules/hdfs/default.nix
index 2b68f9274e17..7f745bd29358 100644
--- a/pkgs/development/python-modules/hdfs/default.nix
+++ b/pkgs/development/python-modules/hdfs/default.nix
@@ -5,6 +5,7 @@
 , lib
 , nose
 , pytestCheckHook
+, pythonOlder
 , requests
 , six
 }:
@@ -12,6 +13,9 @@
 buildPythonPackage rec {
   pname = "hdfs";
   version = "2.5.8";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "mtth";
