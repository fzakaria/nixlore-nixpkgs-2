From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cargo: run libcurl link test when cross-compiling
Date: Mon, 17 Oct 2022 00:20:55 +0000
Message-ID: <196333.patch.f1a5bebf4738@nixpkgs.nixlore.dev>
In-Reply-To: <196333@nixpkgs.nixlore.dev>
References: <196333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196333/commits/f1a5bebf4738918e147470af37c6c52abfb071f2
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not possible to run installCheckPhase when cross-compiling, so we
have to tack this on to postInstall instead.
---
 pkgs/development/compilers/rust/cargo.nix | 28 +++++++++++------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 475d61d06d0a..d37fef615c13 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -62,16 +62,23 @@ rustPlatform.buildRustPackage.override
     # fixes: the cargo feature `edition` requires a nightly version of Cargo, but this is the `stable` channel
     RUSTC_BOOTSTRAP = 1;
 
-    postInstall = ''
-      wrapProgram "$out/bin/cargo" --suffix PATH : "${rustc}/bin"
+    postInstall =
+      ''
+        wrapProgram "$out/bin/cargo" --suffix PATH : "${rustc}/bin"
 
-      installManPage src/tools/cargo/src/etc/man/*
+        installManPage src/tools/cargo/src/etc/man/*
 
-      installShellCompletion --bash --name cargo \
-        src/tools/cargo/src/etc/cargo.bashcomp.sh
+        installShellCompletion --bash --name cargo \
+          src/tools/cargo/src/etc/cargo.bashcomp.sh
 
-      installShellCompletion --zsh src/tools/cargo/src/etc/_cargo
-    '';
+        installShellCompletion --zsh src/tools/cargo/src/etc/_cargo
+      ''
+      + lib.optionalString (!stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isElf) ''
+        # Check that it didn't build its own static libcurl.  This isn't an
+        # installCheck because it should be run even when cross compiling.
+        echo Checking libcurl is dynamically linked...
+        $READELF -a $out/bin/.cargo-wrapped | grep -F 'Shared library: [libcurl.so'
+      '';
 
     checkPhase = ''
       # Disable cross compilation tests
@@ -82,13 +89,6 @@ rustPlatform.buildRustPackage.override
     # Disable check phase as there are failures (4 tests fail)
     doCheck = false;
 
-    doInstallCheck = !stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isElf;
-    installCheckPhase = ''
-      runHook preInstallCheck
-      ${stdenv.cc.targetPrefix}readelf -a $out/bin/.cargo-wrapped | grep -F 'Shared library: [libcurl.so'
-      runHook postInstallCheck
-    '';
-
     meta = with lib; {
       homepage = "https://crates.io";
       description = "Downloads your Rust project's dependencies and builds your project";
