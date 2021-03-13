From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy3.pkgs.cryptography: fix build
Date: Sat, 13 Mar 2021 14:40:52 +0000
Message-ID: <116202.patch.d7da6acbc80b@nixpkgs.nixlore.dev>
In-Reply-To: <116202@nixpkgs.nixlore.dev>
References: <116202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116202/commits/d7da6acbc80baa6da4f3f48557e9df415aca8164
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptools-rust was accidentally added to the wrong list.
---
 pkgs/development/python-modules/cryptography/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index 1038431d31c7..32624e54c400 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -42,6 +42,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = lib.optionals (!isPyPy) [
     cffi
+  ] ++ [
     rustPlatform.cargoSetupHook
     setuptools-rust
   ] ++ (with rustPlatform; [ rust.cargo rust.rustc ]);
