From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocalution: init at (WIP)
Date: Sun, 27 Nov 2022 11:02:45 +0000
Message-ID: <203229.patch.8fd993931515@nixpkgs.nixlore.dev>
In-Reply-To: <203229@nixpkgs.nixlore.dev>
References: <203229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203229/commits/8fd993931515a783e9f76c8e969aeb6417c6e03d
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/rocalution/default.nix          | 99 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +
 2 files changed, 103 insertions(+)
 create mode 100644 pkgs/development/libraries/rocalution/default.nix

diff --git a/pkgs/development/libraries/rocalution/default.nix b/pkgs/development/libraries/rocalution/default.nix
new file mode 100644
index 000000000000..07884dfc67cb
--- /dev/null
+++ b/pkgs/development/libraries/rocalution/default.nix
@@ -0,0 +1,99 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, writeScript
+, cmake
+, rocm-cmake
+, rocm-runtime
+, rocm-device-libs
+, rocm-comgr
+, rocblas
+, rocsparse
+, rocprim
+, rocrand
+, hip
+, openmp
+, openmpi
+, git
+, buildExamples ? false
+, gpuTargets ? null # gpuTargets = [ "gfx803" "gfx900:xnack-" "gfx906:xnack-" ... ]
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rocalution";
+  repoVersion = "2.1.0";
+  rocmVersion = "5.3.3";
+  version = "${finalAttrs.repoVersion}-${finalAttrs.rocmVersion}";
+
+  outputs = [
+    "out"
+  ] ++ lib.optionals buildExamples [
+    "example"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "ROCmSoftwarePlatform";
+    repo = "rocALUTION";
+    rev = "rocm-${finalAttrs.rocmVersion}";
+    hash = "sha256-RO9kTN4BXPlbWjs78TjFe3RuOj6WxiKxfrC0uCLtp2g=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    rocm-cmake
+    hip
+  ];
+
+  buildInputs = [
+    rocm-runtime
+    rocm-device-libs
+    rocm-comgr
+    rocblas
+    rocsparse
+    rocprim
+    rocrand
+    openmp
+    openmpi
+    git
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_CXX_COMPILER=hipcc"
+    "-DSUPPORT_MPI=ON"
+    "-DROCM_PATH=${hip}"
+    "-DHIP_ROOT_DIR=${hip}"
+    # Manually define CMAKE_INSTALL_<DIR>
+    # See: https://github.com/NixOS/nixpkgs/pull/197838
+    "-DCMAKE_INSTALL_BINDIR=bin"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+  ] ++ lib.optionals (gpuTargets != null) [
+    "-DGPU_TARGETS=${lib.strings.concatStringsSep ";" gpuTargets}"
+  ] ++ lib.optionals buildExamples [
+    "-DBUILD_EXAMPLES=ON"
+  ];
+
+  #postInstall = lib.optionalString buildExamples ''
+  #  mkdir -p $example/bin
+  #  mv $out/bin/example_* $example/bin
+  #  rmdir $out/bin
+  #'';
+
+  passthru.updateScript = writeScript "update.sh" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl jq common-updater-scripts
+    json="$(curl -sL "https://api.github.com/repos/ROCmSoftwarePlatform/rocALUTION/releases?per_page=1")"
+    repoVersion="$(echo "$json" | jq '.[0].name | split(" ") | .[1]' --raw-output)"
+    rocmVersion="$(echo "$json" | jq '.[0].tag_name | split("-") | .[1]' --raw-output)"
+    update-source-version rocalution "$repoVersion" --ignore-same-hash --version-key=repoVersion
+    update-source-version rocalution "$rocmVersion" --ignore-same-hash --version-key=rocmVersion
+  '';
+
+  meta = with lib; {
+    description = "Iterative sparse solvers for ROCm";
+    homepage = "https://github.com/ROCmSoftwarePlatform/rocALUTION";
+    license = with licenses; [ mit ];
+    maintainers = teams.rocm.members;
+    broken = finalAttrs.rocmVersion != hip.version;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7a775f04035..4c15d4ccdcb7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14960,6 +14960,10 @@ with pkgs;
     inherit (llvmPackages_rocm) clang llvm;
   };
 
+  rocalution = callPackage ../development/libraries/rocalution {
+    inherit (llvmPackages) openmp;
+  };
+
   rocm-device-libs = callPackage ../development/libraries/rocm-device-libs {
     inherit (llvmPackages_rocm) clang llvm;
   };
