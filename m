From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] flann: enable tests
Date: Wed, 05 Apr 2023 12:45:44 +0000
Message-ID: <224817.patch.d04915c4beff@nixpkgs.nixlore.dev>
In-Reply-To: <224817@nixpkgs.nixlore.dev>
References: <224817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224817/commits/d04915c4beff4ceb28302a548a8ed7c7c04c74e1
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flann/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
index b6910ec0b118..01ab2f8311f5 100644
--- a/pkgs/by-name/fl/flann/package.nix
+++ b/pkgs/by-name/fl/flann/package.nix
@@ -4,12 +4,15 @@
   cmake,
   fetchFromGitHub,
   fetchpatch,
+  fetchurl,
   lz4,
   pkg-config,
   python3,
   stdenv,
   unzip,
   llvmPackages,
+  gtest,
+  hdf5,
   enablePython ? false,
 
   # for passthru.tests
@@ -17,6 +20,25 @@
   flann,
 }:
 
+let
+  hashes = {
+    cloud = "sha256-PaUn4yZ4fuidu+iCOFAFj1172YU9GjP94x/2cYuMJEU=";
+    sift10K = "sha256-nZK3YhIPDuIeHmH5bQ6IQRXwBT4du37vWaW3oBcXfxE=";
+    sift10K_byte = "sha256-X2JckKNyxAa1aLvk4lVZuSc8P2Loox9zfaNQEzWVhN4=";
+    sift100K = "sha256-qs9YIaZdv1JDNatz/YMYF6YTKcUUvkBdALlbev/zpbY=";
+    sift100K_byte = "sha256-CXKpppiR3V+7ZcV+Ef40fxP8sm5ciiGizr3BG4GDBII=";
+    brief100K = "sha256-bF81Kj86kH5wwducEEhMPoesHu2A3kshTCGjrgCqjUU=";
+  };
+  mkTestdata =
+    name:
+    fetchurl {
+      name = "${name}.h5";
+      url = "https://www.cs.ubc.ca/research/flann/uploads/FLANN/datasets/${name}.h5";
+      hash = hashes.${name};
+    };
+
+  testdata = map mkTestdata (lib.attrNames hashes);
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "flann";
   version = "1.9.2";
@@ -68,6 +90,30 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     lib.optional enablePython python3 ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
+  postPatch = lib.optionalString finalAttrs.finalPackage.doCheck ''
+    substituteInPlace test/CMakeLists.txt \
+      --replace-fail "add_dependencies(test flann_ruby_spec)" ""
+
+    ${lib.concatMapStringsSep "\n" (d: "cp -v ${toString d} test/${d.name}") testdata}
+    chmod +w test/*.h5
+  '';
+
+  checkInputs = [
+    gtest
+    hdf5
+  ];
+
+  doCheck = true;
+
+  # 'tests' target builds test, 'test' target runs them
+  postBuild = lib.optionalString finalAttrs.finalPackage.doCheck ''
+    make tests
+  '';
+
+  checkTarget = "test";
+  # use generic stdenv checkPhase
+  checkPhase = null;
+
   passthru.tests = {
     flann-clang = flann.override {
       stdenv = clangStdenv;
