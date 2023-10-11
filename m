From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] llvmPackages_16.llvm: propagate deps to nativeCC in cross build
Date: Wed, 11 Oct 2023 22:18:56 +0000
Message-ID: <260543.patch.ae0f3b0f57a8@nixpkgs.nixlore.dev>
In-Reply-To: <260543@nixpkgs.nixlore.dev>
References: <260543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260543/commits/ae0f3b0f57a8ad78fcfa8a62d312f227a5bcd4ef
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/16/llvm/default.nix        | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/compilers/llvm/16/llvm/default.nix b/pkgs/development/compilers/llvm/16/llvm/default.nix
index c70f9d37a562..d765e6cecda0 100644
--- a/pkgs/development/compilers/llvm/16/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/16/llvm/default.nix
@@ -361,6 +361,26 @@ in
     )
   ];
 
+  # Make sure dependencies are propagated to the native compiler when cross-compiling LLVM.
+  env = lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) (
+    let
+      nativeCC = pkgsBuildBuild.targetPackages.stdenv.cc;
+      deps = lib.concatMap (x: x.all) nativeCC.depsTargetTargetPropagated;
+      devs = lib.pipe deps [
+        (lib.filter (x: x.outputName == "dev"))
+        (map (x: "-isystem ${x}/include"))
+      ];
+      libs = lib.pipe deps [
+        (lib.filter (x: x.outputName == "lib" || x.outputName == "out"))
+        (map (x: "-L${x}/lib"))
+      ];
+    in
+    {
+      "NIX_CFLAGS_COMPILE_${nativeCC.suffixSalt}" = lib.concatStringsSep " " devs;
+      "NIX_LDFLAGS_${nativeCC.suffixSalt}" = lib.concatStringsSep " " libs;
+    }
+  );
+
   postInstall = ''
     mkdir -p $python/share
     mv $out/share/opt-viewer $python/share/opt-viewer
