From: "Felix Uhl" <felix.uhl@netlight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia: Use BinaryBuilder for build
Date: Tue, 17 Jan 2023 00:24:59 +0000
Message-ID: <211162.patch.8f684decde78@nixpkgs.nixlore.dev>
In-Reply-To: <211162@nixpkgs.nixlore.dev>
References: <211162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211162/commits/8f684decde78b6ccda87a0ef138f76ef8551b16d
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/julia/1.8-source.nix            | 53 +++++++++++++
 pkgs/development/compilers/julia/1.8.nix      | 76 ++++++++++++++-----
 .../0003-silence-unnecessary-warning.patch    | 13 ++++
 3 files changed, 125 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/development/compilers/julia/1.8-source.nix
 create mode 100644 pkgs/development/compilers/julia/patches/1.8/0003-silence-unnecessary-warning.patch

diff --git a/pkgs/development/compilers/julia/1.8-source.nix b/pkgs/development/compilers/julia/1.8-source.nix
new file mode 100644
index 000000000000..d91553092fa7
--- /dev/null
+++ b/pkgs/development/compilers/julia/1.8-source.nix
@@ -0,0 +1,53 @@
+{ lib
+, stdenv
+, fetchurl
+, which
+, python3
+, curl
+, xcbuild
+, darwin
+}:
+
+stdenv.mkDerivation rec {
+  pname = "julia-source-with-deps";
+  version = "1.8.5";
+
+  src = fetchurl {
+    url = "https://github.com/JuliaLang/julia/releases/download/v${version}/julia-${version}-full.tar.gz";
+    hash = "sha256-NVVAgKS0085S7yICVDBr1CrA2I7/nrhVkqV9BmPbXfI=";
+  };
+
+  nativeBuildInputs = [
+    which
+    python3
+    curl
+  ] ++ lib.optionals stdenv.isDarwin [
+    xcbuild
+    darwin.DarwinTools
+  ];
+
+  dontPatch = true;
+  dontConfigure = true;
+  # Ensure the move-docs.sh hook doesn't move the doc/ directory to share/doc/
+  forceShare = [ "dummy" ];
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r . "$out/."
+  '';
+
+
+  makeFlags = [ "julia-deps" ];
+  # make julia-deps downloads dependencies from https://cache.julialang.org so this must be a fixed-output derivation
+  outputHash = "0iva2m384vkvxbv8597ririwcmf600my5srn1cv041cscwkpzld5";
+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+
+  meta = with lib; {
+    description = "High-level performance-oriented dynamical language for technical computing";
+    homepage = "https://julialang.org/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nickcao ];
+    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
+  };
+}
diff --git a/pkgs/development/compilers/julia/1.8.nix b/pkgs/development/compilers/julia/1.8.nix
index 1a6d6e7332c1..a05a12568346 100644
--- a/pkgs/development/compilers/julia/1.8.nix
+++ b/pkgs/development/compilers/julia/1.8.nix
@@ -1,37 +1,42 @@
 { lib
 , stdenv
 , fetchurl
+, callPackage
 , which
 , python3
+, patchelf
 , gfortran
-, cmake
 , perl
 , gnum4
 , libxml2
 , openssl
+, unzip
+, xcbuild
+, darwin
 }:
 
 stdenv.mkDerivation rec {
   pname = "julia";
   version = "1.8.5";
 
-  src = fetchurl {
-    url = "https://github.com/JuliaLang/julia/releases/download/v${version}/julia-${version}-full.tar.gz";
-    hash = "sha256-NVVAgKS0085S7yICVDBr1CrA2I7/nrhVkqV9BmPbXfI=";
-  };
+  src = callPackage ./1.8-source.nix { };
 
   patches = [
     ./patches/1.8/0001-skip-building-doc.patch
-    ./patches/1.8/0002-skip-failing-and-flaky-tests.patch
+    ./patches/1.8/0003-silence-unnecessary-warning.patch
   ];
 
   nativeBuildInputs = [
     which
     python3
+    patchelf
     gfortran
-    cmake
     perl
     gnum4
+    unzip
+  ] ++ lib.optionals stdenv.isDarwin [
+    xcbuild
+    darwin.DarwinTools
   ];
 
   buildInputs = [
@@ -39,15 +44,59 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
-  dontUseCmakeConfigure = true;
+  unpackPhase = ''
+    # Copy source from nix store, so we must update the permissions
+    cp -r "$src/." .
+    chmod -R +rw .
+  '';
 
   postPatch = ''
     patchShebangs .
   '';
 
+  preBuild = ''
+    source_version=$(cat "$src/VERSION")
+    if [ "$source_version" != "$version" ]; then
+      echo "Version of source package '$src' ($source_version) does not equal version of this package ($version)!"
+      exit 1
+    fi
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"
+    # Preserve modified times to prevent rebuild during installCheckPhase
+    cp -rp . "$out/."
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    build_dir=$PWD
+    cd $out
+    # The manifest files contain absolute reference paths to $build_dir/usr/share/julia/stdlib/
+    # Preserve modified times to prevent rebuild during installCheckPhase
+    find usr/manifest/ \
+      -type f \
+      -exec touch -r {} _ref \; \
+      -exec sed -i "s|$build_dir|$out|g" {} \; \
+      -exec touch -r _ref {} \;
+    rm -f _ref
+
+    # Rewrite all symlinks that point to $build_dir absolutely to point to $out relatively
+    find . -type l -lname "*$build_dir*" -print0 | while read -d $'\0' l; do
+      target="$(readlink "$l")";
+      new_target=''${target/#"$build_dir"/"$out"};
+      ln -snrfT "$new_target" "$l"
+    done
+  '';
+
+  # Ensure the move-docs.sh hook doesn't move the doc/ directory to share/doc/
+  forceShare = [ "dummy" ];
+
   makeFlags = [
     "prefix=$(out)"
-    "USE_BINARYBUILDER=0"
     # workaround for https://github.com/JuliaLang/julia/issues/47989
     "USE_INTEL_JITEVENTS=0"
   ] ++ lib.optionals stdenv.isx86_64 [
@@ -57,13 +106,6 @@ stdenv.mkDerivation rec {
     "JULIA_CPU_TARGET=generic;cortex-a57;thunderx2t99;armv8.2-a,crypto,fullfp16,lse,rdm"
   ];
 
-  # remove forbidden reference to $TMPDIR
-  preFixup = ''
-    for file in libcurl.so libgmpxx.so; do
-      patchelf --shrink-rpath --allowed-rpath-prefixes ${builtins.storeDir} "$out/lib/julia/$file"
-    done
-  '';
-
   doInstallCheck = true;
   installCheckTarget = "testall";
 
@@ -81,6 +123,6 @@ stdenv.mkDerivation rec {
     homepage = "https://julialang.org/";
     license = licenses.mit;
     maintainers = with maintainers; [ nickcao ];
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
   };
 }
diff --git a/pkgs/development/compilers/julia/patches/1.8/0003-silence-unnecessary-warning.patch b/pkgs/development/compilers/julia/patches/1.8/0003-silence-unnecessary-warning.patch
new file mode 100644
index 000000000000..24900b813d29
--- /dev/null
+++ b/pkgs/development/compilers/julia/patches/1.8/0003-silence-unnecessary-warning.patch
@@ -0,0 +1,13 @@
+diff --git a/Make.inc b/Make.inc
+index 24f5964e9d..633fdfaea3 100644
+--- a/Make.inc
++++ b/Make.inc
+@@ -156,7 +156,7 @@ endif
+ .SUFFIXES:
+ 
+ # find out if git repository is available
+-ifeq ($(shell [ -e $(JULIAHOME)/.git ] && echo true || echo "Warning: git information unavailable; versioning information limited" >&2), true)
++ifeq ($(shell [ -e $(JULIAHOME)/.git ]), true)
+ NO_GIT := 0
+ else
+ NO_GIT := 1
\ No newline at end of file
