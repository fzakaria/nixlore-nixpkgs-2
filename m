From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bintools-wrapper.tests: check that `-flavor` is moved when appropriate
Date: Mon, 15 May 2023 02:20:17 +0000
Message-ID: <231960.patch.b35c63bfcca1@nixpkgs.nixlore.dev>
In-Reply-To: <231960@nixpkgs.nixlore.dev>
References: <231960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231960/commits/b35c63bfcca15354a6476f209759168233833584
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/tests.nix | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/pkgs/build-support/bintools-wrapper/tests.nix b/pkgs/build-support/bintools-wrapper/tests.nix
index 24e621a849b4..d4dc808bab03 100644
--- a/pkgs/build-support/bintools-wrapper/tests.nix
+++ b/pkgs/build-support/bintools-wrapper/tests.nix
@@ -8,6 +8,41 @@
     command = "${binaryName} --version";
   };
 in lib.optionalAttrs finalPackage.isLLVM {
+  # `lld` supports specifying the linker flavor with `-flavor` but requires that
+  # this be the _first_ argument.
+  flavorArgumentParsed = stdenvNoCC.mkDerivation {
+    name = "bintools-wrapper-lld-flavor-arg-test";
+    nativeBuildInputs = [ finalPackage ];
+    buildCommand = ''
+      # We expect `-flavor` to be moved before `--help`:
+      NIX_LDFLAGS_BEFORE="--help" ld -flavor gnu \
+        | grep "supported targets: elf"
+
+      # If `-flavor` isn't the first arg the wrapper should not move it; i.e.
+      # we expect the below to fail with an error about `-flavor`:
+      { ld --gc-sections -flavor gnu || :; } \
+        |& grep "unknown argument '-flavor'"
+
+      # Note that we allow non-zero exit codes for the other linker flavors;
+      # `ld-wrapper` still injects flags that don't account for the linker
+      # flavor and so arg parsing fails on some hostPlatforms.
+
+      # We should be able to specify the `link` flavor:
+      { NIX_LDFLAGS_BEFORE="/help" ld -flavor link || :; } \
+        | grep "Create a DLL"
+
+      # `ld64`:
+      { NIX_LDFLAGS_BEFORE="--help" ld -flavor ld64 || :; } \
+        | grep "macos, ios"
+    '' + lib.optionalString (lib.versionAtLeast "6.0.0" finalPackage.version) ''
+      # wasm support was added to lld in v6.0:
+      # https://github.com/llvm/llvm-project/commit/c94d393ad52b6698b15400ee7a33a68b4bda274b
+      { NIX_LDFLAGS_BEFORE="--help" ld -flavor wasm || :; } \
+        | grep "OVERVIEW: LLVM Linker"
+    '' + ''
+    '';
+  };
+
   # The `lld` package exposes several linker symlinks for its various flavors
   # (`wasm-ld`, `ld64.lld`, `ld.lld`, `lld-link`) as well as an `lld` binary but
   # at the moment we only expose `ld.lld` (and `ld`, a symlink) so that's all
