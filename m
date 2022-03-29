From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: 0.10.0 -> 0.11.1
Date: Tue, 29 Mar 2022 05:07:53 +0000
Message-ID: <162058.c1081408482@nixpkgs.nixlore.dev>
In-Reply-To: <162058@nixpkgs.nixlore.dev>
References: <162058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162058#issuecomment-1081408482
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream seems to be using a build system that doesn't yet have support for building shared libraries for darwin. There's already logic in nixpkgs to work around some of this (since c455bcb27b80879ba32f44b85cb4f8420f53a1d2), so we could continue that trend.


```diff
diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
index 3f25c729ed8..3beec034c26 100644
--- a/pkgs/tools/typesetting/lowdown/default.nix
+++ b/pkgs/tools/typesetting/lowdown/default.nix
@@ -17,17 +17,15 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ which ]
     ++ lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];
 
-  patches = [
-    # for darwin
-    # https://github.com/kristapsdz/lowdown/pull/88
-    (fetchpatch {
-      url = "https://github.com/kristapsdz/lowdown/commit/f41ffde6e86e7adaed6bdf5ecf0e0e2a11eb9bd9.diff";
-      sha256 = "sha256-ALWqgA/Hs+vABLr5fQY7yUl0ml3bamopnkLQoAIYdmY=";
-    })
-  ];
-
   preConfigure = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
     echo 'HAVE_SANDBOX_INIT=0' > configure.local
+  ''
+  # Upstream always passes GNU-style "soname", but cctools expects "install_name".
+  # Whatever name is inserted will be replaced by fixDarwinDylibNames.
+  # https://github.com/kristapsdz/lowdown/issues/87
+  + lib.optionalString stdenv.isDarwin ''
+    substituteInPlace Makefile \
+      --replace soname install_name
   '';
 
   configurePhase = ''
@@ -59,7 +57,7 @@ stdenv.mkDerivation rec {
     in
 
     lib.optionalString (enableShared && stdenv.isDarwin) ''
-      mv $lib/lib/liblowdown.{.so.1,1.dylib}
+      mv $lib/lib/liblowdown.{so.1,1.dylib}
     '' + lib.optionalString enableShared ''
       ln -s $lib/lib/liblowdown*${sharedLibrary}* $lib/lib/liblowdown${sharedLibrary}
     '';

```
