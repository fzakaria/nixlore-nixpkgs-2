From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-flirt: fix on darwin
Date: Tue, 21 Feb 2023 03:11:16 +0000
Message-ID: <217412.patch.bc05d0b09fbd@nixpkgs.nixlore.dev>
In-Reply-To: <217412@nixpkgs.nixlore.dev>
References: <217412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217412/commits/bc05d0b09fbdda3e08c58d2a579d4e8efb137c27
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only ever built on Darwin when libiconv was propagated [0].

[0]: https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.python-flirt.x86_64-darwin/all
---
 pkgs/development/python-modules/python-flirt/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/python-flirt/default.nix b/pkgs/development/python-modules/python-flirt/default.nix
index cbd3de93b6e7..6a8aa431ac4b 100644
--- a/pkgs/development/python-modules/python-flirt/default.nix
+++ b/pkgs/development/python-modules/python-flirt/default.nix
@@ -1,7 +1,9 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , rustPlatform
+, libiconv
 }:
 
 buildPythonPackage rec {
@@ -26,6 +28,10 @@ buildPythonPackage rec {
     maturinBuildHook
   ];
 
+  buildInputs = lib.optionals stdenv.isDarwin [
+    libiconv
+  ];
+
   buildAndTestSubdir = "pyflirt";
 
   cargoDeps = rustPlatform.importCargoLock {
