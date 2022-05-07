From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/22] fides: init at 1.1.0
Date: Sat, 07 May 2022 09:39:05 +0000
Message-ID: <171934.patch.e289e97f65c0@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/e289e97f65c0a209e9de7abb48de5fa8ea816280
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fides/default.nix | 62 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/libraries/fides/default.nix

diff --git a/pkgs/development/libraries/fides/default.nix b/pkgs/development/libraries/fides/default.nix
new file mode 100644
index 000000000000..75981e1382fc
--- /dev/null
+++ b/pkgs/development/libraries/fides/default.nix
@@ -0,0 +1,62 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, fetchpatch
+, cmake
+, adios2
+, vtk-m
+, rapidjson
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fides";
+  version = "1.1.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.kitware.com";
+    owner = "vtk";
+    repo = "fides";
+    rev = "v${version}";
+    sha256 = "oquvV6kyb4b3j0oAKYxUtfjatrZp+7j07y4B1UeMKlA=";
+  };
+
+  patches = [
+    # Fix missing header includes.
+    (fetchpatch {
+      url = "https://gitlab.kitware.com/vtk/fides/-/commit/eb7cd4567e5805f52a657ce70e2596aaa9e735f6.patch";
+      sha256 = "gh5WJCIOvBgy8Y+bes/oCnvlALnRRhHqnZLSENfv5vk=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    adios2
+    vtk-m
+    rapidjson
+  ];
+
+  cmakeFlags = [
+    "-DFIDES_USE_EXTERNAL_RAPIDJSON=ON"
+  ];
+
+  dontUseCmakeBuildDir = true;
+
+  preConfigure = ''
+    # VTK-m does not install targets when `CMAKE_BINARY_DIR=/build/source/build`, thinking it is building itself.
+    # https://gitlab.kitware.com/vtk/vtk-m/-/blob/3b8ead6cb2444fcf50e8f5a5d188d08095ecb95a/CMake/VTKmConfig.cmake.in#L109
+    mkdir -p _build
+    cd _build
+    cmakeDir=..
+  '';
+
+  meta = with lib; {
+    description = "Library that enables interoperable analysis and visualization services with ADIOS2-enabled simulations";
+    homepage = "https://gitlab.kitware.com/vtk/fides";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e407bfb807a..6d159b9e077d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17160,6 +17160,8 @@ with pkgs;
   fftwFloat = fftwSinglePrec; # the configure option is just an alias
   fftwLongDouble = fftw.override { precision = "long-double"; };
 
+  fides = callPackage ../development/libraries/fides { };
+
   filter-audio = callPackage ../development/libraries/filter-audio {};
 
   filtron = callPackage ../servers/filtron {};
