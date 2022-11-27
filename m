From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rocprofiler: init at 5.3.3
Date: Sun, 27 Nov 2022 10:53:34 +0000
Message-ID: <203226.patch.3ab335bc97ef@nixpkgs.nixlore.dev>
In-Reply-To: <203226@nixpkgs.nixlore.dev>
References: <203226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203226/commits/3ab335bc97efc18a813adac2f11c1fa2e0d25c87
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/rocprofiler/default.nix         | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/libraries/rocprofiler/default.nix

diff --git a/pkgs/development/libraries/rocprofiler/default.nix b/pkgs/development/libraries/rocprofiler/default.nix
new file mode 100644
index 000000000000..9f2fb04a17c1
--- /dev/null
+++ b/pkgs/development/libraries/rocprofiler/default.nix
@@ -0,0 +1,63 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, writeScript
+, cmake
+, roctracer
+, hsa-amd-aqlprofile
+, hip
+, numactl
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rocprofiler";
+  rocmVersion = "5.3.3";
+  version = finalAttrs.rocmVersion;
+
+  src = fetchFromGitHub {
+    owner = "ROCm-Developer-Tools";
+    repo = "rocprofiler";
+    rev = "rocm-${finalAttrs.rocmVersion}";
+    hash = "sha256-e7d78nQYTlMAq6nTcGRhNUGu3Ms1qvv17ET5RTgqKyU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    hip
+  ];
+
+  buildInputs = [
+    hsa-amd-aqlprofile
+    numactl
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_C_COMPILER=hipcc"
+    "-DCMAKE_CXX_COMPILER=hipcc"
+    "-DPROF_API_HEADER_PATH=${roctracer.src}/inc/ext"
+  ];
+
+  postPatch = ''
+    patchShebangs test/run.sh
+    patchShebangs bin/*.sh
+  '';
+
+  postInstall = ''
+    patchelf --set-rpath ${lib.makeLibraryPath (finalAttrs.nativeBuildInputs ++ finalAttrs.buildInputs)}:$out/lib $out/lib/rocprofiler/librocprof-tool.so*
+  '';
+
+  passthru.updateScript = writeScript "update.sh" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl jq common-updater-scripts
+    rocmVersion="$(curl -sL "https://api.github.com/repos/ROCm-Developer-Tools/rocprofiler/releases?per_page=1" | jq '.[0].tag_name | split("-") | .[1]' --raw-output)"
+    update-source-version rocprofiler "$rocmVersion" --ignore-same-hash --version-key=rocmVersion
+  '';
+
+  meta = with lib; {
+    description = "Profiling with perf-counters and derived metrics";
+    homepage = "https://github.com/ROCm-Developer-Tools/rocprofiler";
+    license = with licenses; [ mit ]; # mitx11
+    maintainers = teams.rocm.members;
+    broken = finalAttrs.rocmVersion != hip.version;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d146c606d7a2..7548c5969f9f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14950,6 +14950,8 @@ with pkgs;
     inherit (llvmPackages_rocm) clang llvm;
   };
 
+  rocprofiler = callPackage ../development/libraries/rocprofiler { };
+
   hipcub = callPackage ../development/libraries/hipcub { };
 
   hipsparse = callPackage ../development/libraries/hipsparse { };
