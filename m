From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Add zig passthru to use buildZigPackage
Date: Wed, 05 Jul 2023 18:39:52 +0000
Message-ID: <241741.patch.a31e2342b4fe@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741/commits/a31e2342b4feed0775d64533ba4bbe0f321f8245
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/0.10.nix  | 5 +++++
 pkgs/development/compilers/zig/0.9.1.nix | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/development/compilers/zig/0.10.nix b/pkgs/development/compilers/zig/0.10.nix
index 784cae916e34..e6faae637f92 100644
--- a/pkgs/development/compilers/zig/0.10.nix
+++ b/pkgs/development/compilers/zig/0.10.nix
@@ -81,6 +81,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  passthru.buildZigPackage = import ../../../build-support/zig/build-zig-package/default.nix {
+    inherit lib stdenv;
+    zig = finalAttrs.finalPackage;
+  };
+
   meta = {
     homepage = "https://ziglang.org/";
     description =
diff --git a/pkgs/development/compilers/zig/0.9.1.nix b/pkgs/development/compilers/zig/0.9.1.nix
index 908d9a49cd6c..45e8e4360029 100644
--- a/pkgs/development/compilers/zig/0.9.1.nix
+++ b/pkgs/development/compilers/zig/0.9.1.nix
@@ -74,6 +74,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
+  passthru.buildZigPackage = import ../../../build-support/zig/build-zig-package/default.nix {
+    inherit lib stdenv;
+    zig = finalAttrs.finalPackage;
+  };
+
   meta = {
     homepage = "https://ziglang.org/";
     description =
