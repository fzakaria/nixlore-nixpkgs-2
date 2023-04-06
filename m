From: "Ag" <aravindmallapureddy@juspay.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] set the architecture for darwin properly.
Date: Thu, 06 Apr 2023 15:14:18 +0000
Message-ID: <225009.patch.2587c9e3716d@nixpkgs.nixlore.dev>
In-Reply-To: <225009@nixpkgs.nixlore.dev>
References: <225009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225009/commits/2587c9e3716d12ffb689c86102df504250154c6f
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/osrm-backend/darwin.patch | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/osrm-backend/darwin.patch b/pkgs/servers/osrm-backend/darwin.patch
index 55396d7eaae2..0aa57e4e1b81 100644
--- a/pkgs/servers/osrm-backend/darwin.patch
+++ b/pkgs/servers/osrm-backend/darwin.patch
@@ -17,12 +17,14 @@ index e49fac2..25e3302 100644
  if(ENABLE_MASON)
    # versions in use
    set(MASON_BOOST_VERSION "1.65.1")
-@@ -405,7 +413,7 @@ endif()
+@@ -405,7 +413,8 @@ endif()
  if(APPLE)
    set(CMAKE_OSX_DEPLOYMENT_TARGET "10.10")
    execute_process(COMMAND xcrun --sdk macosx --show-sdk-path OUTPUT_VARIABLE CMAKE_OSX_SYSROOT OUTPUT_STRIP_TRAILING_WHITESPACE)
++  execute_process(COMMAND uname -m OUTPUT_VARIABLE JAMBA_OSX_NATIVE_ARCHITECTURE OUTPUT_STRIP_TRAILING_WHITESPACE)
 -  set(CMAKE_OSX_ARCHITECTURES "x86_64")
-+  set(CMAKE_OSX_ARCHITECTURES "arm64")
-   message(STATUS "Set Architecture to x64 on OS X")
++  set(CMAKE_OSX_ARCHITECTURES "${JAMBA_OSX_NATIVE_ARCHITECTURE}")
++  message(STATUS "Set Architecture to ${JAMBA_OSX_NATIVE_ARCHITECTURE} on OS X")
+-  message(STATUS "Set Architecture to x64 on OS X")
    exec_program(uname ARGS -v  OUTPUT_VARIABLE DARWIN_VERSION)
    string(REGEX MATCH "[0-9]+" DARWIN_VERSION ${DARWIN_VERSION})
