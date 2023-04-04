From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.load_libstdcxx: init at 0.0.1
Date: Tue, 04 Apr 2023 18:04:38 +0000
Message-ID: <224686.patch.735206ed3c97@nixpkgs.nixlore.dev>
In-Reply-To: <224686@nixpkgs.nixlore.dev>
References: <224686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224686/commits/735206ed3c9702068566bbb5c9fa9dea27550cf7
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../CMakeLists.txt                            | 27 ++++++
 .../python-imports-check-libstdcxx/basic.nix  | 37 ++++++++
 .../default.nix                               | 85 +++++++++++++++++++
 .../python-imports-check-libstdcxx/main.cc    | 51 +++++++++++
 .../test_forward_compatibility_fails.py       | 43 ++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 6 files changed, 245 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-imports-check-libstdcxx/CMakeLists.txt
 create mode 100644 pkgs/development/python-modules/python-imports-check-libstdcxx/basic.nix
 create mode 100644 pkgs/development/python-modules/python-imports-check-libstdcxx/default.nix
 create mode 100644 pkgs/development/python-modules/python-imports-check-libstdcxx/main.cc
 create mode 100644 pkgs/development/python-modules/python-imports-check-libstdcxx/test_forward_compatibility_fails.py

diff --git a/pkgs/development/python-modules/python-imports-check-libstdcxx/CMakeLists.txt b/pkgs/development/python-modules/python-imports-check-libstdcxx/CMakeLists.txt
new file mode 100644
index 000000000000..2de55f7ebda3
--- /dev/null
+++ b/pkgs/development/python-modules/python-imports-check-libstdcxx/CMakeLists.txt
@@ -0,0 +1,27 @@
+cmake_minimum_required(VERSION 3.14)
+
+project(PythonImportsCheckLibstdcxx LANGUAGES CXX)
+
+find_package(Python REQUIRED COMPONENTS Development Interpreter)
+find_package(pybind11 CONFIG REQUIRED)
+
+option(LOAD_LIBSTDCXX_INSTALL_SITE_PACKAGES "Path to the install location"
+       ${Python_SITEARCH})
+
+   # CMake seems to ignore the default value specified by option(), somehow:
+set(LOAD_LIBSTDCXX_MODULE_NAME "load_libstdcxx" CACHE BOOL "Name of the python module")
+option(LOAD_LIBSTDCXX_MODULE_NAME "Name of the python module" "load_libstdcxx")
+
+python_add_library(load_libstdcxx MODULE WITH_SOABI main.cc)
+target_link_libraries(load_libstdcxx PRIVATE pybind11::headers)
+target_compile_features(load_libstdcxx PRIVATE cxx_std_20)
+target_compile_definitions(
+  load_libstdcxx
+  PRIVATE -DLOAD_LIBSTDCXX_MODULE_NAME=${LOAD_LIBSTDCXX_MODULE_NAME})
+set_target_properties(load_libstdcxx PROPERTIES OUTPUT_NAME
+                                                ${LOAD_LIBSTDCXX_MODULE_NAME})
+
+install(
+  TARGETS load_libstdcxx
+  COMPONENT python
+  DESTINATION ${LOAD_LIBSTDCXX_INSTALL_SITE_PACKAGES}/)
diff --git a/pkgs/development/python-modules/python-imports-check-libstdcxx/basic.nix b/pkgs/development/python-modules/python-imports-check-libstdcxx/basic.nix
new file mode 100644
index 000000000000..5b7247a737be
--- /dev/null
+++ b/pkgs/development/python-modules/python-imports-check-libstdcxx/basic.nix
@@ -0,0 +1,37 @@
+{ lib
+, cmake
+, pybind11
+, buildPythonPackage
+, python3
+, callPackage
+}:
+
+buildPythonPackage {
+  pname = "load_libstdcxx";
+  version = "0.0.1";
+
+  format = "other";
+
+  src = lib.sourceFilesBySuffices ./. [ ".txt" ".cc" ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+  buildInputs = [
+    pybind11
+  ];
+
+  cmakeFlags = [
+    "-DLOAD_LIBSTDCXX_INSTALL_SITE_PACKAGES=${placeholder "out"}/${python3.sitePackages}"
+  ];
+
+  pythonImportsCheck = [
+    "load_libstdcxx"
+  ];
+
+  meta = with lib; {
+    license = licenses.lgpl2Plus;
+    maintainers = with maintainers; [ SomeoneSerge ];
+  };
+
+}
diff --git a/pkgs/development/python-modules/python-imports-check-libstdcxx/default.nix b/pkgs/development/python-modules/python-imports-check-libstdcxx/default.nix
new file mode 100644
index 000000000000..79c192ab4c05
--- /dev/null
+++ b/pkgs/development/python-modules/python-imports-check-libstdcxx/default.nix
@@ -0,0 +1,85 @@
+{ lib
+, gcc12Stdenv # The last release
+, gcc11Stdenv # Second-to-last, don't forget to bump
+, buildPythonPackage
+, python3
+, callPackage
+, psutil
+}:
+
+let
+  basic = callPackage ./basic.nix { };
+
+  # We could expose just "basic", but we want to hydra to fail if the following
+  # sanity checks do not pass:
+
+  loadOld = basic.overridePythonAttrs (a: {
+    pname = "${basic.pname}-load-old";
+    buildInputs = a.buildInputs ++ [
+      gcc11Stdenv.cc.cc.lib
+    ];
+    nativeBuildInputs = a.nativeBuildInputs ++ [
+      gcc11Stdenv.cc
+    ];
+    cmakeFlags = a.cmakeFlags ++ [
+      "-DLOAD_LIBSTDCXX_MODULE_NAME=load_libstdcxx_old"
+    ];
+    pythonImportsCheck = [
+      "load_libstdcxx_old"
+    ];
+  });
+
+  # The mistake we're trying to avoid is linking things in a way that we can
+  # accidentally load an old libstdc++ before we import another python module
+  # that needs symbols from a newer libstdc++. We do that by appending
+  # load_libstdcxx at the end of pythonImportsCheck: e.g. if after importing
+  # tensorflow we spoil the namespace with an old libstdc++, load_libstdcxx
+  # should fail.
+
+  # The following derivation verifies that if we first import
+  # load_libstdcxx_old and then import load_libstdcxx_new, we do indeed get an
+  # ImportError.
+  checkFails = basic.overridePythonAttrs (a: {
+    pname = "${basic.pname}-check-fails";
+    src = lib.sourceFilesBySuffices ./. [ ".txt" ".cc" ".py" ];
+
+    buildInputs = a.buildInputs ++ [
+      gcc12Stdenv.cc.cc.lib
+    ];
+    nativeBuildInputs = a.nativeBuildInputs ++ [
+      gcc12Stdenv.cc
+    ];
+
+    dontUseCmakeBuildDir = true;
+    cmakeFlags = a.cmakeFlags ++ [
+      "-DLOAD_LIBSTDCXX_MODULE_NAME=load_libstdcxx_new"
+    ];
+
+    nativeCheckInputs = [
+      loadOld
+      psutil
+    ];
+
+    # Verify backward compatibility
+    pythonImportsCheck = [
+      "load_libstdcxx_new"
+      "load_libstdcxx_old"
+    ];
+
+    # This variable is read by ./test_forward_compatibility_fails.py 
+    EXPECTED_LIBSTDCXX = "${gcc11Stdenv.cc.cc.lib}";
+
+    # Now verify there's no forward compatibility
+    preInstallCheck = ''
+      ${python3.interpreter} test_forward_compatibility_fails.py
+    '';
+  });
+in
+basic.overridePythonAttrs (a: {
+  nativeCheckInputs = [
+    # Make hydra run checks
+    checkFails
+  ];
+
+  passthru.tests = { inherit basic loadOld checkFails; };
+})
diff --git a/pkgs/development/python-modules/python-imports-check-libstdcxx/main.cc b/pkgs/development/python-modules/python-imports-check-libstdcxx/main.cc
new file mode 100644
index 000000000000..c4b5c0d97ec1
--- /dev/null
+++ b/pkgs/development/python-modules/python-imports-check-libstdcxx/main.cc
@@ -0,0 +1,51 @@
+#include <pybind11/pybind11.h>
+#include <pybind11/stl.h>
+
+#include <condition_variable>
+#include <mutex>
+#include <thread>
+
+#ifndef LOAD_LIBSTDCXX_MODULE_NAME
+#error Missing -DLOAD_LIBSTDCXX_MODULE_NAME
+#endif
+
+PYBIND11_MODULE(LOAD_LIBSTDCXX_MODULE_NAME, m) {
+  m.doc() = R"pbdoc(
+        This module doesn't do anything,
+        it only makes the python interpreter load a libstdc++.
+        Nixpkgs uses this to ensure that their python packages do not segfault just because of order of imports
+    )pbdoc";
+
+  // Make sure we actually require some symbols from libstdc++
+  // E.g. earlier we've observed the combination of [ "torch" "zmq" ]  fail
+  // because of std::condition_variable
+  m.def("dummy", []() {
+    // Copy-pasted from
+    // https://en.cppreference.com/w/cpp/thread/condition_variable
+    //
+    std::mutex mutex;
+    std::condition_variable cv;
+    bool ready = false;
+    bool processed = false;
+
+    std::thread worker([&]() {
+      std::unique_lock guard(mutex);
+      cv.wait(guard, [&] { return ready; });
+      processed = true;
+      guard.unlock();
+      cv.notify_one();
+    });
+
+    {
+      std::scoped_lock guard(mutex);
+      ready = true;
+    }
+    cv.notify_one();
+    {
+      std::unique_lock guard(mutex);
+      cv.wait(guard, [&] { return processed; });
+    }
+
+    worker.join();
+  });
+}
diff --git a/pkgs/development/python-modules/python-imports-check-libstdcxx/test_forward_compatibility_fails.py b/pkgs/development/python-modules/python-imports-check-libstdcxx/test_forward_compatibility_fails.py
new file mode 100644
index 000000000000..0745b2336048
--- /dev/null
+++ b/pkgs/development/python-modules/python-imports-check-libstdcxx/test_forward_compatibility_fails.py
@@ -0,0 +1,43 @@
+"""
+TODO: explain why we want this to fail and how
+"""
+
+import os
+import sys
+
+assert (
+    "EXPECTED_LIBSTDCXX" in os.environ
+), "The derivation failed to export EXPECTED_LIBSTDCXX"
+
+expected_libstdcxx_root = os.environ["EXPECTED_LIBSTDCXX"]
+
+import load_libstdcxx_old
+import psutil
+
+try:
+    import load_libstdcxx_new
+except ImportError:
+    print(f"python-imports-check-load-libstdcxx successfuly fails", file=sys.stderr)
+    sys.exit(0)
+print(
+    "python-imports-check-load-libstdcxx doesn't fail the naive forward"
+    " compatibility test, it probably needs to be updated.",
+    file=sys.stderr,
+)
+
+loaded_libraries = [x.path for x in psutil.Process(os.getpid()).memory_maps()]
+loaded_libraries = [x for x in loaded_libraries if "libstdc++" in x]
+
+assert loaded_libraries, "Didn't load either version of libstdc++"
+
+assert all(x.startswith(expected_libstdcxx_root) for x in loaded_libraries), (
+    "The python interpreter didn't load the old version of libstdc++:"
+    f" {loaded_libraries=}. Expected one from {expected_libstdcxx_root}"
+)
+
+print(
+    "The python interpreter has correctly loaded the old version of"
+    f" libstdc++ as expected: {loaded_libraries}",
+    file=sys.stderr,
+)
+sys.exit(1)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 267dc6f25fc6..37ea7e65fe00 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5652,6 +5652,8 @@ self: super: with self; {
 
   lmtpd = callPackage ../development/python-modules/lmtpd { };
 
+  load_libstdcxx = callPackage ../development/python-modules/python-imports-check-libstdcxx { };
+
   loca = callPackage ../development/python-modules/loca { };
 
   localimport = callPackage ../development/python-modules/localimport { };
