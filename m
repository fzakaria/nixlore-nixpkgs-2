From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added necessary meta information for wasm platform
Date: Sat, 13 Jun 2020 06:32:39 +0000
Message-ID: <90223.patch.e1b2f63721e2@nixpkgs.nixlore.dev>
In-Reply-To: <90223@nixpkgs.nixlore.dev>
References: <90223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90223/commits/e1b2f63721e2461b99cd6cfa78b37665f76b17b1
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix                         | 3 +++
 lib/systems/parse.nix                           | 2 ++
 pkgs/build-support/bintools-wrapper/default.nix | 1 +
 3 files changed, 6 insertions(+)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index a839b3d3d573..3adad681e032 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -22,6 +22,8 @@ let
 
     "wasm64-wasi" "wasm32-wasi"
 
+    "wasm32-unknown"
+
     "powerpc64le-linux"
 
     "riscv32-linux" "riscv64-linux"
@@ -71,6 +73,7 @@ in {
   wasi    = filterDoubles predicates.isWasi;
   windows = filterDoubles predicates.isWindows;
   genode  = filterDoubles predicates.isGenode;
+  wasm    = filterDoubles predicates.isWasm;
 
   embedded = filterDoubles predicates.isNone;
 
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 648e7c270240..a25e30832015 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -280,6 +280,7 @@ rec {
     windows = { execFormat = pe;      families = { }; };
     ghcjs   = { execFormat = unknown; families = { }; };
     genode  = { execFormat = elf;     families = { }; };
+    unknown = { execFormat = unknown; families = { }; };
   } // { # aliases
     # 'darwin' is the kernel for all of them. We choose macOS by default.
     darwin = kernels.macos;
@@ -342,6 +343,7 @@ rec {
     uclibceabihf = { float = "soft"; };
     uclibceabi   = { float = "hard"; };
     uclibc       = {};
+    wasm = {};
 
     unknown = {};
   };
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 84020505a635..bc5b6b298f6c 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -185,6 +185,7 @@ stdenv.mkDerivation {
       else if targetPlatform.isAvr then "avr"
       else if targetPlatform.isAlpha then "alpha"
       else if targetPlatform.isVc4 then "vc4"
+      else if targetPlatform.isWasm then "wasm"
       else throw "unknown emulation for platform: ${targetPlatform.config}";
     in if targetPlatform.useLLVM or false then ""
        else targetPlatform.platform.bfdEmulation or (fmt + sep + arch);
