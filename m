From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/37] pythonPackages.trezor: fix buildInputs
Date: Tue, 03 Nov 2020 11:06:00 +0000
Message-ID: <102613.patch.b7ae8be2d2ba@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/b7ae8be2d2baf938224abbe7e2aa6976ec4812d9
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trezor/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
index 96acedf1bd8d..594d59404173 100644
--- a/pkgs/development/python-modules/trezor/default.nix
+++ b/pkgs/development/python-modules/trezor/default.nix
@@ -35,6 +35,10 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  buildInputs = lib.optionals stdenv.isLinux [
+    trezor-udev-rules
+  ];
+
   requiredPythonModules = [
     attrs
     click
@@ -50,8 +54,6 @@ buildPythonPackage rec {
     rlp
     shamir-mnemonic
     typing-extensions
-  ] ++ lib.optionals stdenv.isLinux [
-    trezor-udev-rules
   ];
 
   checkInputs = [
