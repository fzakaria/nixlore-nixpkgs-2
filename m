From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv.mkDerivation: add better support for meson cross compiling
Date: Fri, 14 Jul 2023 09:33:38 +0000
Message-ID: <243436.patch.8b7a30082fc0@nixpkgs.nixlore.dev>
In-Reply-To: <243436@nixpkgs.nixlore.dev>
References: <243436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243436/commits/8b7a30082fc044b3dfe658642be2abc5ed04eb28
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to cross-compile DPDK I was not able to set additional
properties in the meson cross-compilation file. Therefore add support
for additional properties and binary definitions for meson.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/stdenv/generic/make-derivation.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 745426915987..dcca56a2b02b 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -111,6 +111,8 @@ let
 , configureFlags ? []
 , cmakeFlags ? []
 , mesonFlags ? []
+, mesonExtraCrossProperties ? []
+, mesonExtraCrossBinaries ? []
 , # Target is not included by default because most programs don't care.
   # Including it then would cause needless mass rebuilds.
   #
@@ -393,6 +395,7 @@ else let
           crossFile = builtins.toFile "cross-file.conf" ''
             [properties]
             needs_exe_wrapper = ${lib.boolToString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)}
+            ${lib.concatStringsSep "\n" mesonExtraCrossProperties}
 
             [host_machine]
             system = '${stdenv.targetPlatform.parsed.kernel.name}'
@@ -402,6 +405,7 @@ else let
 
             [binaries]
             llvm-config = 'llvm-config-native'
+            ${lib.concatStringsSep "\n" mesonExtraCrossBinaries}
           '';
           crossFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ "--cross-file=${crossFile}" ];
         in crossFlags ++ mesonFlags;
