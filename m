From: "Anton Desyatov" <anton.dessiatov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-iot-securetunneling-localproxy: init at 2.0.1
Date: Thu, 09 Sep 2021 07:41:20 +0000
Message-ID: <137163.patch.a3ce91cbc2f0@nixpkgs.nixlore.dev>
In-Reply-To: <137163@nixpkgs.nixlore.dev>
References: <137163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137163/commits/a3ce91cbc2f0bf9c37aebad6cc5fa3a2f8211b29
X-GitHub-Login: anton-dessiatov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cmake.patch                               | 52 +++++++++++++++++++
 .../default.nix                               | 34 ++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 88 insertions(+)
 create mode 100644 pkgs/tools/virtualization/aws-iot-securetunneling-localproxy/cmake.patch
 create mode 100644 pkgs/tools/virtualization/aws-iot-securetunneling-localproxy/default.nix

diff --git a/pkgs/tools/virtualization/aws-iot-securetunneling-localproxy/cmake.patch b/pkgs/tools/virtualization/aws-iot-securetunneling-localproxy/cmake.patch
new file mode 100644
index 000000000000..b9b4f5ba99e6
--- /dev/null
+++ b/pkgs/tools/virtualization/aws-iot-securetunneling-localproxy/cmake.patch
@@ -0,0 +1,52 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 007d79f..63389f9 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -27,7 +27,7 @@ set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin)
+ 
+ # Configure Compiler flags
+ if (UNIX OR APPLE)
+-    set(CUSTOM_COMPILER_FLAGS "-O2 -D_FORTIFY_SOURCE=2 -fPIE -Wall -Werror")
++    set(CUSTOM_COMPILER_FLAGS "-O2 -D_FORTIFY_SOURCE=2 -fPIE -Wall -Werror -DBOOST_ALLOW_DEPRECATED_HEADERS -DBOOST_LOG_DYN_LINK")
+     set(TEST_COMPILER_FLAGS "${CUSTOM_COMPILER_FLAGS} -D_AWSIOT_TUNNELING_NO_SSL")
+ elseif (WIN32 OR MSVC)
+     set(CUSTOM_COMPILER_FLAGS "/W4 /DYNAMICBASE /NXCOMPAT /analyze")
+@@ -66,15 +66,8 @@ find_package(Catch2 REQUIRED)
+ #########################################
+ # Boost dependencies                    #
+ #########################################
+-set_property(GLOBAL PROPERTY Boost_USE_STATIC_LIBS ON)
+-set_property(GLOBAL PROPERTY Boost_USE_DEBUG_RUNTIME OFF)
+-#set_property(GLOBAL PROPERTY Boost_USE_MULTITHREADED ON)
+-find_package(Boost 1.68.0 REQUIRED COMPONENTS system log log_setup thread program_options date_time filesystem)
++find_package(Boost 1.69.0 REQUIRED COMPONENTS system log log_setup thread program_options date_time filesystem)
+ include_directories(${Boost_INCLUDE_DIRS})
+-foreach(BOOST_LIB ${Boost_LIBRARIES})
+-    string(REPLACE ${CMAKE_SHARED_LIBRARY_SUFFIX} ${CMAKE_STATIC_LIBRARY_SUFFIX} BOOST_STATIC_LIB ${BOOST_LIB})
+-    list(APPEND Boost_STATIC_LIBRARIES ${BOOST_STATIC_LIB})
+-endforeach()
+ 
+ #########################################
+ # Target : Build aws-tunnel-local-proxy #
+@@ -98,7 +91,7 @@ endif()
+ target_link_libraries(${AWS_TUNNEL_LOCAL_PROXY_TARGET_NAME} ${CMAKE_THREAD_LIBS_INIT})
+ target_link_libraries(${AWS_TUNNEL_LOCAL_PROXY_TARGET_NAME} OpenSSL::SSL)
+ target_link_libraries(${AWS_TUNNEL_LOCAL_PROXY_TARGET_NAME} OpenSSL::Crypto)
+-target_link_libraries(${AWS_TUNNEL_LOCAL_PROXY_TARGET_NAME} ${Boost_STATIC_LIBRARIES})
++target_link_libraries(${AWS_TUNNEL_LOCAL_PROXY_TARGET_NAME} ${Boost_LIBRARIES})
+ target_link_libraries(${AWS_TUNNEL_LOCAL_PROXY_TARGET_NAME} ${Protobuf_LITE_STATIC_LIBRARY})
+ 
+ 
+@@ -106,10 +99,11 @@ include_directories(${PROJECT_SOURCE_DIR}/src)
+ target_link_libraries(${AWS_TUNNEL_LOCAL_PROXY_TEST_NAME} ${CMAKE_THREAD_LIBS_INIT})
+ target_link_libraries(${AWS_TUNNEL_LOCAL_PROXY_TEST_NAME} OpenSSL::SSL)
+ target_link_libraries(${AWS_TUNNEL_LOCAL_PROXY_TEST_NAME} OpenSSL::Crypto)
+-target_link_libraries(${AWS_TUNNEL_LOCAL_PROXY_TEST_NAME} ${Boost_STATIC_LIBRARIES})
++target_link_libraries(${AWS_TUNNEL_LOCAL_PROXY_TEST_NAME} ${Boost_LIBRARIES})
+ target_link_libraries(${AWS_TUNNEL_LOCAL_PROXY_TEST_NAME} ${Protobuf_LITE_STATIC_LIBRARY})
+ 
+ 
+ set_property(TARGET ${AWS_TUNNEL_LOCAL_PROXY_TARGET_NAME} APPEND_STRING PROPERTY COMPILE_FLAGS ${CUSTOM_COMPILER_FLAGS})
+ set_property(TARGET ${AWS_TUNNEL_LOCAL_PROXY_TEST_NAME} APPEND_STRING PROPERTY COMPILE_FLAGS ${TEST_COMPILER_FLAGS})
+ 
++install(TARGETS ${AWS_TUNNEL_LOCAL_PROXY_TARGET_NAME})
diff --git a/pkgs/tools/virtualization/aws-iot-securetunneling-localproxy/default.nix b/pkgs/tools/virtualization/aws-iot-securetunneling-localproxy/default.nix
new file mode 100644
index 000000000000..51d2f64cc686
--- /dev/null
+++ b/pkgs/tools/virtualization/aws-iot-securetunneling-localproxy/default.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchFromGitHub, cmake, boost, protobuf, openssl, catch2 }:
+
+stdenv.mkDerivation rec {
+  pname = "aws-iot-securetunneling-localproxy";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "aws-samples";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-WGAzf66TaDpzqbdDzP8wyaC89G8FOH0tgR4to+QtYEU=";
+  };
+
+  # The patch addresses several issues:
+  #  1. aws-iot-securetunneling-localproxy sources declare Boost dependency at 1.68.0. We have
+  #     1.69.0 at Nixpkgs currently. I've tested that the application works just fine when compiled
+  #     against 1.69.0, so the patch modifies build scripts to allow for it.
+  #  2. Current version of boost (1.69.0 at the moment of writing) emits warnings that break the
+  #     build. Workaround is to use `BOOST_ALLOW_DEPRECATED_HEADERS` and comes from
+  #     https://github.com/boostorg/random/issues/49
+  #  3. aws-iot-securetunneling-localproxy attemps to link to Boost Log library statically while
+  #     Nixpkgs builds it for dynamic linking. The patch switches linkage mode.
+  patches = [ ./cmake.patch ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ boost protobuf openssl catch2 ];
+
+  meta = with lib; {
+    description = "C++ implementation of a local proxy for the AWS IoT Secure Tunneling service";
+    homepage = "https://github.com/aws-samples/aws-iot-securetunneling-localproxy";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ anton-dessiatov ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89756d2669c1..70f0afd9f3f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1884,6 +1884,8 @@ with pkgs;
 
   aws = callPackage ../tools/virtualization/aws { };
 
+  aws-iot-securetunneling-localproxy = callPackage ../tools/virtualization/aws-iot-securetunneling-localproxy { };
+
   aws_mturk_clt = callPackage ../tools/misc/aws-mturk-clt { };
 
   awstats = callPackage ../tools/system/awstats { };
