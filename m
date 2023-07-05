From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] Initial buildZigPackage
Date: Wed, 05 Jul 2023 18:39:44 +0000
Message-ID: <241741.patch.c10ea61e0ead@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741/commits/c10ea61e0eade6bf7c92427c2e1c6ba93b80c0de
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: figsoda <figsoda@pm.me>
Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
Co-authored-by: roberth <robert@roberthensing.nl>
Co-authored-by: fortuneteller2k <lythe1107@gmail.com>
---
 .../zig/build-zig-package/default.nix         | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/build-support/zig/build-zig-package/default.nix

diff --git a/pkgs/build-support/zig/build-zig-package/default.nix b/pkgs/build-support/zig/build-zig-package/default.nix
new file mode 100644
index 000000000000..032c2d92b727
--- /dev/null
+++ b/pkgs/build-support/zig/build-zig-package/default.nix
@@ -0,0 +1,44 @@
+{ lib, stdenv, zig }:
+argsFun:
+
+let
+  wrapDerivation = f:
+    stdenv.mkDerivation (finalAttrs:
+      f (lib.toFunction argsFun finalAttrs)
+    );
+in
+wrapDerivation (
+  { strictDeps ? true
+  , nativeBuildInputs ? [ ]
+  , meta ? { }
+  , ...
+  }@attrs:
+
+  attrs // {
+    inherit strictDeps;
+    nativeBuildInputs = [ zig ] ++ nativeBuildInputs;
+
+    buildPhase = attrs.buildPhase or ''
+      runHook preBuild
+      export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
+      zig build -Drelease-safe -Dcpu=baseline $zigBuildFlags
+      runHook postBuild
+    '';
+
+    checkPhase = attrs.checkPhase or ''
+      runHook preCheck
+      zig build test
+      runHook postCheck
+    '';
+
+    installPhase = attrs.installPhase or ''
+      runHook preInstall
+      zig build -Drelease-safe -Dcpu=baseline $zigBuildFlags --prefix $out install
+      runHook postInstall
+    '';
+
+    meta = {
+      inherit (zig.meta) platforms;
+    } // meta;
+  }
+)
