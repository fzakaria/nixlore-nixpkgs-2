From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pykep: init at 2.6
Date: Sun, 01 Jan 2023 23:25:04 +0000
Message-ID: <208683.patch.ba503f750d50@nixpkgs.nixlore.dev>
In-Reply-To: <208683@nixpkgs.nixlore.dev>
References: <208683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208683/commits/ba503f750d50d3c289e9872aed4f8fc45d52b879
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pykep/default.nix          | 116 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 118 insertions(+)
 create mode 100644 pkgs/development/python-modules/pykep/default.nix

diff --git a/pkgs/development/python-modules/pykep/default.nix b/pkgs/development/python-modules/pykep/default.nix
new file mode 100644
index 000000000000..6cf6720c0166
--- /dev/null
+++ b/pkgs/development/python-modules/pykep/default.nix
@@ -0,0 +1,116 @@
+{ lib
+, stdenv
+, toPythonModule
+, fetchFromGitHub
+, cmake
+, boost
+
+# Python package dependencies:
+, matplotlib
+, numba
+, scikit-learn
+, scipy
+}:
+
+let
+  version = "2.6";
+  src = fetchFromGitHub {
+    owner = "esa";
+    repo = "pykep";
+    rev = "v${version}";
+    sha256 = "sha256-iqCge8WX3WEFbf4BmCHU0EV3HFv1O8L7CNNt2q88yfc=";
+  };
+
+  mkMetaWithSuffix = suffix: with lib; {
+    description = "scientific library providing basic tools for research in interplanetary trajectory design (${suffix})";
+    homepage = "https://esa.github.io/pykep";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ nh2 ];
+  };
+
+  # Note [split-pykep]:
+  #
+  # The package is split into 2 parts: The C++ "keplerian_toolbox",
+  # and the Python "pykep", controlled by the CMake variables
+  #     -DPYKEP_BUILD_KEP_TOOLBOX=yes/no
+  #     -DPYKEP_BUILD_PYKEP=yes/no
+  # as described on:
+  # https://esa.github.io/pykep/installation.html#installation-from-source
+  #
+  # > They cannot be on at the same time, and only one must be chosen.
+  # see: # https://github.com/esa/pykep/blob/6425e53f0efd74997a7ad6873791f355e2ae2e93/CMakeLists.txt#L19-L20
+  #
+  # The dependencies are taken from:
+  # https://esa.github.io/pykep/installation.html#dependencies
+
+  keplerian_toolbox = stdenv.mkDerivation rec {
+    pname = "keplerian_toolbox";
+
+    inherit version;
+    inherit src;
+
+    cmakeFlags = [
+      # From:
+      #     https://esa.github.io/pykep/installation.html#installation-from-source
+      "-DBoost_NO_BOOST_CMAKE=ON"
+
+      # Part 1 from [split-pykep]
+      "-DPYKEP_BUILD_KEP_TOOLBOX=yes"
+      "-DPYKEP_BUILD_PYKEP=no"
+      "-DPYKEP_BUILD_SPICE=yes"
+    ];
+
+    nativeBuildInputs = [
+      cmake
+    ];
+
+    buildInputs = [
+      boost
+    ];
+
+    doCheck = true;
+
+    meta = mkMetaWithSuffix "C++ part";
+  };
+
+  pykep = toPythonModule (stdenv.mkDerivation rec {
+    pname = "pykep";
+
+    inherit version;
+    inherit src;
+
+    cmakeFlags = [
+      # From:
+      #     https://esa.github.io/pykep/installation.html#installation-from-source
+      "-DBoost_NO_BOOST_CMAKE=ON"
+
+      # Part 2 from https://esa.github.io/pykep/installation.html#installation-from-source
+      "-DPYKEP_BUILD_KEP_TOOLBOX=no"
+      "-DPYKEP_BUILD_PYKEP=yes"
+      "-DPYKEP_BUILD_TESTS=no"
+    ];
+
+    nativeBuildInputs = [
+      cmake
+    ];
+
+    buildInputs = [
+      keplerian_toolbox
+    ];
+
+    propagatedBuildInputs = [
+      boost
+      matplotlib
+      numba
+      scikit-learn
+      scipy
+    ];
+
+    doCheck = true;
+
+    pythonImportsCheck = [ "pykep" ];
+
+    meta = mkMetaWithSuffix "C++ part";
+  });
+in
+  pykep
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 51719fbde161..76bbc0f40a7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8025,6 +8025,8 @@ self: super: with self; {
 
   pykerberos = callPackage ../development/python-modules/pykerberos { };
 
+  pykep = callPackage ../development/python-modules/pykep { };
+
   pykeyatome = callPackage ../development/python-modules/pykeyatome { };
 
   pykira = callPackage ../development/python-modules/pykira { };
