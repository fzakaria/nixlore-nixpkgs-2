From: "Gautier DI FOLCO" <gautier.difolco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pulsar-client-cpp: init at 2.8.1
Date: Sun, 21 Nov 2021 18:24:31 +0000
Message-ID: <146913.patch.3b8359a198d6@nixpkgs.nixlore.dev>
In-Reply-To: <146913@nixpkgs.nixlore.dev>
References: <146913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146913/commits/3b8359a198d6a6b4f92b235e4bd92fcbd8854769
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/pulsar-client-cpp/default.nix   | 71 +++++++++++++++++++
 .../reader_configuration_includes.diff        | 13 ++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/libraries/pulsar-client-cpp/default.nix
 create mode 100644 pkgs/development/libraries/pulsar-client-cpp/reader_configuration_includes.diff

diff --git a/pkgs/development/libraries/pulsar-client-cpp/default.nix b/pkgs/development/libraries/pulsar-client-cpp/default.nix
new file mode 100644
index 000000000000..6eee43ec4220
--- /dev/null
+++ b/pkgs/development/libraries/pulsar-client-cpp/default.nix
@@ -0,0 +1,71 @@
+{ stdenv
+, lib
+, pkgs
+, fetchurl
+, boost17x
+, clang
+, cmake
+, curl
+, gcc
+, jsoncpp
+, log4cxx
+, openssl
+, pkgconfig
+, protobuf
+, python3
+, snappy
+, zlib
+, zstd
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pulsar-client-cpp";
+  version = "2.8.1";
+
+  src = fetchurl {
+    sha512 = "23i95k6gs5lh6gw6v6hybv6z8rfzc3mfgj2agb6iicad9ia2sf46wr3rqzi9bdhp0c990vcvn72bkz13i0hnh1hj5gnwqin339a2g0x";
+    url = "https://archive.apache.org/dist/pulsar/pulsar-${version}/apache-pulsar-${version}-src.tar.gz";
+  };
+
+  sourceRoot = "apache-pulsar-${version}-src/pulsar-client-cpp";
+
+  # python3 used in cmake script to calculate some values
+  nativeBuildInputs = [ cmake python3 pkgconfig ]
+    ++ lib.optionals stdenv.isDarwin [ clang ]
+    ++ lib.optionals stdenv.isLinux [ gcc ];
+
+  buildInputs = [ boost17x jsoncpp log4cxx openssl protobuf snappy zstd curl zlib ];
+
+  # since we cant expand $out in cmakeFlags
+  preConfigure = ''cmakeFlags="$cmakeFlags -DCMAKE_INSTALL_LIBDIR=${placeholder "out"}/lib"'';
+
+  cmakeFlags = [
+    "-DBUILD_TESTS=OFF"
+    "-DBUILD_PYTHON_WRAPPER=OFF"
+  ];
+
+  patches = [ ./reader_configuration_includes.diff ];
+  enableParallelBuilding = true;
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    echo ${lib.escapeShellArg ''
+      #include <pulsar/Client.h>
+      int main (int argc, char **argv) {
+        pulsar::Client client("pulsar://localhost:6650");
+        return 0;
+      }
+    ''} > test.cc
+  ${if stdenv.isDarwin
+    then "$CC++ test.cc -L $out/lib -I $out/include -lpulsar -o test"
+    else "g++ test.cc -L $out/lib -I $out/include -lpulsar -o test" }
+  '';
+
+  meta = with lib; {
+    homepage = "https://pulsar.apache.org/docs/en/client-libraries-cpp";
+    description = "Apache Pulsar C++ library";
+    platforms = [ "x86_64-darwin" "x86_64-linux" "aarch64-darwin" ];
+    license = licenses.asl20;
+    maintainers = with maintainers; [ gdifolco ];
+  };
+}
diff --git a/pkgs/development/libraries/pulsar-client-cpp/reader_configuration_includes.diff b/pkgs/development/libraries/pulsar-client-cpp/reader_configuration_includes.diff
new file mode 100644
index 000000000000..6ad483e64f2c
--- /dev/null
+++ b/pkgs/development/libraries/pulsar-client-cpp/reader_configuration_includes.diff
@@ -0,0 +1,13 @@
+diff --git a/include/pulsar/c/reader_configuration.h b/include/pulsar/c/reader_configuration.h
+index 9d07476f82a..cc8436cdc46 100644
+--- a/include/pulsar/c/reader_configuration.h
++++ b/include/pulsar/c/reader_configuration.h
+@@ -20,6 +20,8 @@
+ #pragma once
+ 
+ #include <pulsar/defines.h>
++#include <pulsar/c/message.h>
++#include <pulsar/c/reader.h>
+ 
+ #ifdef __cplusplus
+ extern "C" {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a57a684905bc..a7a03c53d1a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19214,6 +19214,8 @@ with pkgs;
 
   pugixml = callPackage ../development/libraries/pugixml { };
 
+  pulsar-client-cpp = callPackage ../development/libraries/pulsar-client-cpp { };
+
   pylode = callPackage ../misc/pylode {};
 
   python-qt = callPackage ../development/libraries/python-qt {
