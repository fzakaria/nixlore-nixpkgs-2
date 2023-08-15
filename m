From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] libgcc: assert that it is built by gcc of same version
Date: Tue, 15 Aug 2023 08:58:05 +0000
Message-ID: <249301.patch.760460086170@nixpkgs.nixlore.dev>
In-Reply-To: <249301@nixpkgs.nixlore.dev>
References: <249301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249301/commits/760460086170439ce712a6dc3f6912baa0cb8bd9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit checks that libgcc is being built by gcc, and that the
gcc it is being built by is exactly the same version.  Any other
combination of compiler and libgcc is unlikely to work.
---
 pkgs/development/libraries/gcc/libgcc/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/gcc/libgcc/default.nix b/pkgs/development/libraries/gcc/libgcc/default.nix
index e2fbf55876fa..f63feca2af21 100644
--- a/pkgs/development/libraries/gcc/libgcc/default.nix
+++ b/pkgs/development/libraries/gcc/libgcc/default.nix
@@ -137,4 +137,10 @@ in stdenv.mkDerivation (finalAttrs: {
     ln -s "$out/lib/gcc/${stdenv.hostPlatform.config}/${finalAttrs.version}"/* "$out/lib"
     ln -s "$dev/lib/gcc/${stdenv.hostPlatform.config}/${finalAttrs.version}/include"/* "$dev/include/"
   '';
+
+  meta =
+    assert !stdenv.cc.cc.isGNU -> throw "you must use GCC to compile libgcc";
+    assert (stdenv.cc.cc.version != finalAttrs.finalPackage.version)
+           -> throw "you tried to use ${stdenv.cc.cc.name} (${stdenv.cc.cc}) to compile ${finalAttrs.finalPackage.name}";
+    { };
 })
