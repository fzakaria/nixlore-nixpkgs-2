From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] custom-sysroot: replace preferLocalBuild with runCommandLocal
Date: Sun, 08 Aug 2021 22:19:12 +0000
Message-ID: <133195.patch.5701e5423950@nixpkgs.nixlore.dev>
In-Reply-To: <133195@nixpkgs.nixlore.dev>
References: <133195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133195/commits/5701e54239503de7196be3279e7f916a457f0c7a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the core motivation was to get rid of phases.
phases itself is a whitelisting procedure when building packages.
this has one major issue: forgetting fixupPhase

there is a new approach by blacklisting every single phase, that is not needed. e.g. dontConfigure = true;

i could use the blacklisting here, but this would produce a lot of lines to prevent the usage of phases. Therefore I did some thinking and cam up with the runCommandLocal, which does nearly the same thing like preferLocalBuild` and additionally executes the few lines of code.

So overall the process does not really change, except there are fewer lines and phases is removed.
---
 pkgs/build-support/rust/sysroot/default.nix | 26 +++++++++------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/build-support/rust/sysroot/default.nix b/pkgs/build-support/rust/sysroot/default.nix
index 4db7cf0dc392..0846f8568613 100644
--- a/pkgs/build-support/rust/sysroot/default.nix
+++ b/pkgs/build-support/rust/sysroot/default.nix
@@ -1,25 +1,21 @@
-{ stdenv, rust, rustPlatform, buildPackages }:
+{ stdenv, rust, rustPlatform, buildPackages, runCommandLocal }:
 
 { shortTarget, originalCargoToml, target, RUSTFLAGS }:
 
 let
-  cargoSrc = stdenv.mkDerivation {
-    name = "cargo-src";
-    preferLocalBuild = true;
-    phases = [ "installPhase" ];
-    installPhase = ''
-      RUSTC_SRC=${rustPlatform.rustcSrc.override { minimalContent = false; }} ORIG_CARGO=${originalCargoToml} \
-        ${buildPackages.python3.withPackages (ps: with ps; [ toml ])}/bin/python3 ${./cargo.py}
-      mkdir -p $out
-      cp Cargo.toml $out/Cargo.toml
-      cp ${./Cargo.lock} $out/Cargo.lock
-    '';
-  };
-in rustPlatform.buildRustPackage {
+  cargoSrc = runCommandLocal "cargo-src" { } ''
+    RUSTC_SRC=${rustPlatform.rustcSrc.override { minimalContent = false; }} ORIG_CARGO=${originalCargoToml} \
+      ${buildPackages.python3.withPackages (ps: with ps; [ toml ])}/bin/python3 ${./cargo.py}
+    mkdir -p $out
+    cp Cargo.toml $out/Cargo.toml
+    cp ${./Cargo.lock} $out/Cargo.lock
+  '';
+in
+rustPlatform.buildRustPackage {
   inherit target RUSTFLAGS;
 
   name = "custom-sysroot";
-  src =  cargoSrc;
+  src = cargoSrc;
 
   RUSTC_BOOTSTRAP = 1;
   __internal_dontAddSysroot = true;
