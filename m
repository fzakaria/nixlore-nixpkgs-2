From: "Vanessasaurus" <814322+vsoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] caliper: init add 2.8.0
Date: Sun, 30 Oct 2022 21:36:51 +0000
Message-ID: <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
In-Reply-To: <198721@nixpkgs.nixlore.dev>
References: <198721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198721/commits/3265d559d2fafd68855a11648692e60227452467
X-GitHub-Login: vsoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding LLNL/Caliper along with one required dependency,
LLNL/Adiak (v0.2.2).

Signed-off-by: Vanessasaurus <814322+vsoch@users.noreply.github.com>
---
 pkgs/development/libraries/adiak/default.nix  | 58 ++++++++++++
 .../development/libraries/caliper/default.nix | 92 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +
 3 files changed, 153 insertions(+)
 create mode 100644 pkgs/development/libraries/adiak/default.nix
 create mode 100644 pkgs/development/libraries/caliper/default.nix

diff --git a/pkgs/development/libraries/adiak/default.nix b/pkgs/development/libraries/adiak/default.nix
new file mode 100644
index 000000000000..138d3b117754
--- /dev/null
+++ b/pkgs/development/libraries/adiak/default.nix
@@ -0,0 +1,58 @@
+{ lib, stdenv, fetchFromGitHub, cmake
+
+# These should be either / or (or not at all, default)
+, withOpenmpi? false, openmpi
+, withMpich ? false, mpich
+, shared ? !stdenv.hostPlatform.isStatic
+}:
+
+# This shows the original package specification for the spack package manager
+# https://github.com/spack/spack/blob/develop/var/spack/repos/builtin/packages/adiak/package.py
+
+let
+   onOffBool = b: if b then "ON" else "OFF";
+   withMPI = withMpich == true || withOpenmpi == true;
+in
+
+# We can't have both mpis being used (is this the right way to do this?)
+assert (withMpich && !withOpenmpi) || (!withMpich && withOpenmpi) || (!withMpich && !withOpenmpi);
+
+stdenv.mkDerivation rec {
+  pname = "adiak";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "LLNL";
+    repo = "Adiak";
+    rev = "950e3bfb91519ecb7b7ee7fa3063bfab23c0e2c9";
+    hash = "sha256-3thZAvob06pwTga5+UePOf68ipX1oo+sMVYTspZd6Zk=";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [ cmake ] ++
+
+    # These shouldn't be both provided
+    lib.optional withOpenmpi openmpi ++
+    lib.optional withMpich mpich;
+
+  # TODO how do these translate over (and is it needed)?
+  # args.append("-DMPI_CXX_COMPILER=%s" % self.spec["mpi"].mpicxx)
+  # args.append("-DMPI_C_COMPILER=%s" % self.spec["mpi"].mpicc)
+  cmakeFlags = [
+    "-DENABLE_MPI=${onOffBool withMPI}"
+    "-DBUILD_SHARED_LIBS=${onOffBool shared}"
+    "-DENABLE_TESTS=OFF"
+  ];
+
+  meta = with lib; {
+    description = "Metadata collector for HPC application runs";
+    longDescription = ''
+      Collect metadata about HPC application runs and provide it
+      to tools.
+    '';
+    homepage = "https://github.com/LLNL/Adiak";
+    license = licenses.mit;
+    maintainers = [ maintainers.vsoch ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/caliper/default.nix b/pkgs/development/libraries/caliper/default.nix
new file mode 100644
index 000000000000..59f7f01d4842
--- /dev/null
+++ b/pkgs/development/libraries/caliper/default.nix
@@ -0,0 +1,92 @@
+{ lib, stdenv, fetchurl, python3, cmake, adiak, papi
+, withCuda ? false, cudatoolkit
+, withRocm ? false, rocm-runtime
+, withFortran ? false, gfortran
+, withOpenmpi ? false, openmpi
+, withMpich ? false, mpich
+, libunwindSupport ? true, libunwind
+, libpfmSupport ? true, libpfm
+, elfutilsSupport ? true, elfutils
+, shared ? !stdenv.hostPlatform.isStatic
+}:
+
+# This shows us the original specification for the package from the spack package manager
+# https://github.com/spack/spack/blob/develop/var/spack/repos/builtin/packages/caliper/package.py
+
+let
+   onOffBool = b: if b then "ON" else "OFF";
+   withMPI = (withMpich == true || withOpenmpi == true);
+in
+
+# We can't have both mpis being used (is this the right way to do this?)
+assert (withMpich && !withOpenmpi) || (!withMpich && withOpenmpi) || (!withMpich && !withOpenmpi);
+
+stdenv.mkDerivation rec {
+  pname = "caliper";
+  version = "2.8.0";
+
+  src = fetchurl {
+    url = "https://github.com/LLNL/Caliper/archive/v${version}.tar.gz";
+    sha256 = "17807b364b5ac4b05997ead41bd173e773f9a26ff573ff2fe61e0e70eab496e4";
+  };
+
+  # We can eventually add these variants if needed
+  # depends_on("sosflow@spack", when="@1.0:1+sosflow")
+  # variant("gotcha", default=is_linux, description="Enable GOTCHA support")
+  # variant("sampler", default=is_linux, description="Enable sampling support on Linux")
+  # variant("sosflow", default=False, description="Enable SOSflow support")
+  # variant("fortran", default=False, description="Enable Fortran support")
+
+  buildInputs = [ cmake python3 papi adiak ]
+    ++ lib.optional libpfmSupport libpfm
+    ++ lib.optional libunwindSupport libunwind
+    ++ lib.optional elfutilsSupport elfutils
+    ++ lib.optional withOpenmpi openmpi
+    ++ lib.optional withMpich mpich;
+
+  # TODO how do these translate over (and is it needed)?
+  # ("-DPYTHON_EXECUTABLE=%s" % spec["python"].command.path),
+  # args.append("-DPAPI_PREFIX=%s" % spec["papi"].prefix)
+  # args.append("-DLIBDW_PREFIX=%s" % spec["elfutils"].prefix)
+  # args.append("-DLIBPFM_INSTALL=%s" % spec["libpfm4"].prefix)
+  # args.append("-DCUDA_TOOLKIT_ROOT_DIR=%s" % spec["cuda"].prefix)
+  # technically only works with cuda 10.2+, otherwise cupti is in
+  # ${CUDA_TOOLKIT_ROOT_DIR}/extras/CUPTI
+  # args.append("-DCUPTI_PREFIX=%s" % spec["cuda"].prefix)
+  # args.append("-DROCM_PREFIX=%s" % spec["hsa-rocr-dev"].prefix)
+  # args.append("-DSOS_PREFIX=%s" % spec["sosflow"].prefix)
+
+  cmakeFlags = [
+     "-DENABLE_MPI=${onOffBool withMPI}"
+     "-DBUILD_SHARED_LIBS=${onOffBool shared}"
+     "-DWITH_LIBDW=${onOffBool elfutilsSupport}"
+       "-DWITH_LIBPFM=${onOffBool libpfmSupport}"
+       "-DWITH_FORTRAN=${onOffBool withFortran}"
+       "-DWITH_CUPTI=${onOffBool withCuda}"
+       "-DWITH_NVTX=${onOffBool withCuda}"
+       "-DWITH_ROCTRACER=${onOffBool withRocm}"
+       "-DWITH_LIBUNWIND=${onOffBool libunwindSupport}"
+       "-DWITH_ROCTX=${onOffBool withRocm}"
+       "-DWITH_ADIAK=ON"
+       "-DWITH_PAPI=ON"
+       "-DWITH_SAMPLER=ON"
+       "-DWITH_GOTCHA=OFF"
+       "-DWITH_SOSFLOW=OFF"
+       "-DBUILD_TESTING=OFF"
+       "-DBUILD_DOCS=OFF"
+  ];
+
+  meta = with lib; {
+    description = "Program instrumentation and performance measurement framework";
+    longDescription = ''
+      A program instrumentation and performance measurement
+      framework. It is designed as a performance analysis toolbox in a
+      library, allowing one to bake performance analysis capabilities
+      directly into applications and activate them at runtime.
+    '';
+    homepage = "https://github.com/LLNL/Caliper";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.vsoch ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 620228dba2b7..2c3199608074 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4224,6 +4224,7 @@ with pkgs;
   };
 
   amoco = callPackage ../tools/security/amoco { };
+  adiak  = callPackage ../development/libraries/adiak { };
 
   anbox = callPackage ../os-specific/linux/anbox {
     protobuf = protobuf_21;
@@ -4641,6 +4642,8 @@ with pkgs;
 
   calendar-cli = callPackage ../tools/networking/calendar-cli { };
 
+  caliper  = callPackage ../development/libraries/caliper { };
+
   cameradar = callPackage ../tools/security/cameradar { };
 
   candle = libsForQt5.callPackage ../applications/misc/candle { };
