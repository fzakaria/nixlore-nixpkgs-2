From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bintools-wrapper.tests: init
Date: Mon, 15 May 2023 02:20:16 +0000
Message-ID: <231960.patch.4e24b8309831@nixpkgs.nixlore.dev>
In-Reply-To: <231960@nixpkgs.nixlore.dev>
References: <231960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231960/commits/4e24b830983152050f87c94392f996168cae88b0
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/default.nix | 10 ++++++++--
 pkgs/build-support/bintools-wrapper/tests.nix   | 17 +++++++++++++++++
 2 files changed, 25 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/build-support/bintools-wrapper/tests.nix

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index acc433496b0e..f3017dd5bfb7 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -8,6 +8,7 @@
 { name ? ""
 , lib
 , stdenvNoCC
+, testers ? {}
 , bintools ? null, libc ? null, coreutils ? null, shell ? stdenvNoCC.shell, gnugrep ? null
 , netbsd ? null, netbsdCross ? null
 , sharedLibraryLoader ?
@@ -100,7 +101,7 @@ let
 
 in
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = targetPrefix
     + (if name != "" then name else "${bintoolsName}-wrapper");
   version = if bintools == null then "" else bintoolsVersion;
@@ -113,6 +114,11 @@ stdenv.mkDerivation {
     inherit targetPrefix suffixSalt;
     inherit bintools libc nativeTools nativeLibc nativePrefix isGNU isLLVM;
 
+    tests = import ./tests.nix {
+      inherit lib stdenvNoCC testers;
+      inherit (finalAttrs) finalPackage;
+    };
+
     emacsBufferSetup = pkgs: ''
       ; We should handle propagation here too
       (mapc
@@ -397,4 +403,4 @@ stdenv.mkDerivation {
   } // optionalAttrs useMacosReexportHack {
     platforms = lib.platforms.darwin;
   };
-}
+})
diff --git a/pkgs/build-support/bintools-wrapper/tests.nix b/pkgs/build-support/bintools-wrapper/tests.nix
new file mode 100644
index 000000000000..24e621a849b4
--- /dev/null
+++ b/pkgs/build-support/bintools-wrapper/tests.nix
@@ -0,0 +1,17 @@
+{ stdenvNoCC
+, lib
+, finalPackage
+, testers
+}: let
+  testVersion = { binaryName }: testers.testVersion {
+    package = finalPackage;
+    command = "${binaryName} --version";
+  };
+in lib.optionalAttrs finalPackage.isLLVM {
+  # The `lld` package exposes several linker symlinks for its various flavors
+  # (`wasm-ld`, `ld64.lld`, `ld.lld`, `lld-link`) as well as an `lld` binary but
+  # at the moment we only expose `ld.lld` (and `ld`, a symlink) so that's all
+  # we test for here:
+  ldVersion = testVersion { binaryName = "ld"; };
+  ldLldVersion = testVersion { binaryName = "ld.lld"; };
+}
