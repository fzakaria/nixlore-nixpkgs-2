From: "Jelle Besseling" <jelle@pingiun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wasmer: fix Darwin build
Date: Sat, 12 Jun 2021 12:37:42 +0000
Message-ID: <126665.patch.d54cf8100bef@nixpkgs.nixlore.dev>
In-Reply-To: <126665@nixpkgs.nixlore.dev>
References: <126665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126665/commits/d54cf8100bef1efee5446d365c4276d7b150ed89
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wasmer/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/wasmer/default.nix b/pkgs/development/python-modules/wasmer/default.nix
index 373e7a0a2203..14cac4998831 100644
--- a/pkgs/development/python-modules/wasmer/default.nix
+++ b/pkgs/development/python-modules/wasmer/default.nix
@@ -1,7 +1,9 @@
 { lib
+, stdenv
 , rustPlatform
 , fetchFromGitHub
 , buildPythonPackage
+, libiconv
 }:
 let
   pname = "wasmer";
@@ -26,6 +28,8 @@ in buildPythonPackage rec {
 
   nativeBuildInputs = with rustPlatform; [ cargoSetupHook maturinBuildHook ];
 
+  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
+
   buildAndTestSubdir = "packages/api";
 
   doCheck = false;
