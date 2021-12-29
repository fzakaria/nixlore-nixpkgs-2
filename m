From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spike: do not re-evaluate nixpkgs
Date: Wed, 29 Dec 2021 11:13:12 +0000
Message-ID: <152580.patch.8e3ff64369a6@nixpkgs.nixlore.dev>
In-Reply-To: <152580@nixpkgs.nixlore.dev>
References: <152580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152580/commits/8e3ff64369a66a36df59489033dd4f82d9f98b19
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid breaking flakes pure evaluation by using pkgsCross to get RISC-V
test binaries.
---
 pkgs/applications/virtualization/spike/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/spike/default.nix b/pkgs/applications/virtualization/spike/default.nix
index 6161c006357c..7db42c71092f 100644
--- a/pkgs/applications/virtualization/spike/default.nix
+++ b/pkgs/applications/virtualization/spike/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchgit, dtc, fetchpatch }:
+{ lib, stdenv, fetchgit, dtc, fetchpatch, pkgsCross }:
 
 stdenv.mkDerivation rec {
   pname = "spike";
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   doInstallCheck = true;
   installCheckPhase =
     let
-      riscvPkgs = import ../../../.. { crossSystem = lib.systems.examples.riscv64-embedded; };
+      riscvPkgs = pkgsCross.riscv64-embedded;
     in
     ''
       runHook preInstallCheck
