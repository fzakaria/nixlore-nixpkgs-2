From: =?utf-8?q?Milan_P=C3=A4ssler?= <milan@petabyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Partially revert "pythonPackages.setuptools-rust: cleanup, add pythonImportsCheck"
Date: Thu, 04 Mar 2021 00:03:17 +0000
Message-ID: <115026.patch.76e222e62fed@nixpkgs.nixlore.dev>
In-Reply-To: <115026@nixpkgs.nixlore.dev>
References: <115026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115026/commits/76e222e62fed1f4edf4703edd777965959b3830e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This partially reverts commit 81331f20a59b040899b8f7b9c048209b625c5b3c.
Disabling checkPhase in setuptools-rust broke the build of some pandoc
dependencies.
---
 pkgs/development/python-modules/setuptools-rust/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
index e24c771457fc..5abf6955526c 100644
--- a/pkgs/development/python-modules/setuptools-rust/default.nix
+++ b/pkgs/development/python-modules/setuptools-rust/default.nix
@@ -22,10 +22,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ semantic-version setuptools toml ];
 
-  # no tests
-  doCheck = false;
-  pythonImportsCheck = [ "setuptools_rust" ];
-
   meta = with lib; {
     description = "Setuptools plugin for Rust support";
     homepage = "https://github.com/PyO3/setuptools-rust";
