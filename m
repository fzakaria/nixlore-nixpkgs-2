From: "Drew Risinger" <10198051+drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] intel-mpi: init at 2021.8.0
Date: Tue, 28 Mar 2023 01:26:11 +0000
Message-ID: <223471.patch.dff586795569@nixpkgs.nixlore.dev>
In-Reply-To: <223471@nixpkgs.nixlore.dev>
References: <223471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223471/commits/dff586795569ceef23e81eb73da34a0e15e64228
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Intel oneAPI MPI library.
---
 .../libraries/intel-mpi/default.nix           | 81 +++++++++++++++++++
 pkgs/development/libraries/intel-mpi/test.nix | 45 +++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 128 insertions(+)
 create mode 100644 pkgs/development/libraries/intel-mpi/default.nix
 create mode 100644 pkgs/development/libraries/intel-mpi/test.nix

diff --git a/pkgs/development/libraries/intel-mpi/default.nix b/pkgs/development/libraries/intel-mpi/default.nix
new file mode 100644
index 000000000000..689c8abb9991
--- /dev/null
+++ b/pkgs/development/libraries/intel-mpi/default.nix
@@ -0,0 +1,81 @@
+{ lib
+, stdenvNoCC
+, callPackage
+, fetchurl
+, rpmextract
+}:
+let
+  version = "2021.8.0";
+  rel = "25329";
+  oneapi-mpi = fetchurl {
+    url = "https://yum.repos.intel.com/oneapi/intel-oneapi-mpi-${version}-${version}-${rel}.x86_64.rpm";
+    sha256 = "sha256-6RPaGXKPa3InyFar4dypV0lhkpzL/2NDXyXeGFkNQvE=";
+  };
+  oneapi-mpi-devel = fetchurl {
+    url = "https://yum.repos.intel.com/oneapi/intel-oneapi-mpi-devel-${version}-${version}-${rel}.x86_64.rpm";
+    sha256 = "sha256-e4Kx1EUzZ5B9tac/TWzJf0qUA++TpdntM+H/4UAL4VQ=";
+  };
+in
+stdenvNoCC.mkDerivation {
+  pname = "intel-mpi";
+  inherit version;
+  dontUnpack = true;  # unpack using rpmextract
+  # do not modify the binary per license agreement
+  dontStrip = true;
+  dontPatchELF = true;
+
+  nativeBuildInputs = [ rpmextract ];
+
+  buildPhase = ''
+    rpmextract ${oneapi-mpi}
+    rpmextract ${oneapi-mpi-devel}
+  '';
+
+  installPhase = ''
+    # hardcode MPI root paths for any scripts (non-binary-files found via grep)
+    for f in $(find opt/intel/oneapi/mpi/${version}/bin -type f -exec grep -Il . "{}" \; ) ; do
+      substituteInPlace $f \
+        --replace $\{I_MPI_ROOT} "$out" \
+        --replace '$I_MPI_ROOT' "$out"
+    done
+
+    # License
+    install -Dm0655 -t $out/share/doc/mpi opt/intel/oneapi/mpi/${version}/licensing/*.txt
+
+    # Binaries
+    # mkdir -p $out/bin
+    cp -r opt/intel/oneapi/mpi/${version}/bin $out
+    rm $out/bin/impi_info
+
+    # Libraries (dynamic + static)
+    # mkdir -p $out/lib
+    cp -a opt/intel/oneapi/mpi/${version}/lib $out/
+
+    # Headers
+    cp -r opt/intel/oneapi/mpi/${version}/include $out/
+
+    # CMake Config: none found?
+
+    # TODO: include man files?
+    # echo "TODO: finish implementation" && exit 1
+  '';
+
+  passthru.tests = {
+    pkg-config = callPackage ./test.nix {intel-mpi-devel-src = oneapi-mpi-devel;};
+  };
+
+  meta = with lib; {
+    description = "Intel OneAPI Message Passing Interface (MPI) Library";
+    longDescription = ''
+      Intel® MPI Library is a multifabric message-passing library that implements
+      the open source MPICH specification. Use the library to create, maintain,
+      and test advanced, complex applications that perform better on HPC clusters
+      based on Intel® and compatible processors.
+    '';
+    homepage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/mpi-library.html";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.issl;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ drewrisinger ];
+  };
+}
diff --git a/pkgs/development/libraries/intel-mpi/test.nix b/pkgs/development/libraries/intel-mpi/test.nix
new file mode 100644
index 000000000000..a41fabcad76e
--- /dev/null
+++ b/pkgs/development/libraries/intel-mpi/test.nix
@@ -0,0 +1,45 @@
+{ stdenv
+, intel-mpi
+, pkg-config
+, intel-mpi-devel-src
+, rpmextract
+}:
+stdenv.mkDerivation rec {
+  pname = "intel-mpi-test";
+  version = intel-mpi.version;
+
+  nativeBuildInputs = [ rpmextract pkg-config ];
+  buildInputs = [ intel-mpi ];
+  dontUnpack = true;
+
+  env.test_exts = toString ["c" "cpp"];
+
+  buildPhase = ''
+    rpmextract ${intel-mpi-devel-src}
+    cd opt/intel/oneapi/mpi/${version}/test
+
+    # note that -lstdc++ is required for some reason, not sure why it's not auto-populated?
+
+    # regular Nix build
+    for ext in ''${test_exts[@]}; do
+      gcc test.''${ext} -o test_''${ext}.exe $(pkg-config --cflags --libs impi) -lstdc++
+    done
+
+    # Clear Nix flags to only use pkg-config options
+    for ext in ''${test_exts[@]}; do
+      NIX_CFLAGS_COMPILE="" NIX_LDFLAGS="" gcc test.''${ext} -o test_''${ext}.exe $(pkg-config --cflags --libs impi) -lstdc++
+    done
+  '';
+
+  # requires some output to be a successful derivation
+  installPhase = ''
+    echo "Success" > $out
+  '';
+
+  # TODO: tests require mpiexec.hydra to be running?
+  # checkPhase = ''
+  #   for ext in ''${test_exts[@]}; do
+  #     mpiexec -n 1 -ppn 1 ./test_''${ext}.exe
+  #   done
+  # '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01b088004bbf..d9401fb1f27f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20795,6 +20795,8 @@ with pkgs;
 
   intel-media-driver = callPackage ../development/libraries/intel-media-driver { };
 
+  intel-mpi = callPackage ../development/libraries/intel-mpi { };
+
   intltool = callPackage ../development/tools/misc/intltool { };
 
   ios-cross-compile = callPackage ../development/compilers/ios-cross-compile/9.2.nix { };
