From: "Anton Tayanovskyy" <anton@pulumi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pulumi-bin: make LD_LIBRARY_PATH edit optional
Date: Tue, 31 Aug 2021 15:36:54 +0000
Message-ID: <136304.patch.395f9dffc0ed@nixpkgs.nixlore.dev>
In-Reply-To: <136304@nixpkgs.nixlore.dev>
References: <136304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136304/commits/395f9dffc0ed4e40252b7920a0c2e9b5ffd26b3b
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
index 89fee3e61605..78e20a0f82d7 100644
--- a/pkgs/tools/admin/pulumi/default.nix
+++ b/pkgs/tools/admin/pulumi/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, autoPatchelfHook, makeWrapper }:
+{ lib, stdenv, fetchurl, autoPatchelfHook, makeWrapper, preserveLdLibraryPath ? false }:
 
 with lib;
 
@@ -17,7 +17,7 @@ in stdenv.mkDerivation {
   installPhase = ''
     mkdir -p $out/bin
     cp * $out/bin/
-  '' + optionalString stdenv.isLinux ''
+  '' + optionalString (stdenv.isLinux && !preserveLdLibraryPath) pres''
     wrapProgram $out/bin/pulumi --set LD_LIBRARY_PATH "${stdenv.cc.cc.lib}/lib"
   '';
 
