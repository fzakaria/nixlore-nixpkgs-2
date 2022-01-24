From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] testGraphical: use nixosTest
Date: Mon, 24 Jan 2022 21:38:23 +0000
Message-ID: <156613.patch.c85244b676b1@nixpkgs.nixlore.dev>
In-Reply-To: <156613@nixpkgs.nixlore.dev>
References: <156613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613/commits/c85244b676b107a4ebf97a18f2201a1058125ac1
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 4 ++--
 pkgs/top-level/stage.nix                | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index dc5a2394b95e..09b43f00ead8 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, stdenvNoCC, lndir, runtimeShell, shellcheck }:
+{ lib, stdenv, stdenvNoCC, lndir, runtimeShell, shellcheck, nixosTest }:
 
 rec {
 
@@ -819,7 +819,7 @@ rec {
     { package
     , command ? "${package.meta.mainProgram or package.pname or package.name}"
     , expectedText ? "File" # Very very common in menu bars.
-    }: import ../../nixos/tests/make-test-python.nix ({ pkgs, ... }: {
+    }: nixosTest ({ pkgs, ... }: {
       name = "${package.name}-test-graphical";
 
       machine = { ... }: {
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 9d34ddb3685f..caf215486e71 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -80,6 +80,7 @@ let
       inherit (self) runtimeShell stdenv stdenvNoCC;
       inherit (self.pkgsBuildHost) shellcheck;
       inherit (self.pkgsBuildHost.xorg) lndir;
+      inherit (self) nixosTest;
     };
 
   stdenvBootstappingAndPlatforms = self: super: let
