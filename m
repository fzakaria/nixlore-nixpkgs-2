From: "gbtb" <goodbetterthebeast3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcoredbg: 1.2.0-825 -> 2.0.0-895
Date: Wed, 11 May 2022 11:21:03 +0000
Message-ID: <172551.patch.e6d5a401838d@nixpkgs.nixlore.dev>
In-Reply-To: <172551@nixpkgs.nixlore.dev>
References: <172551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172551/commits/e6d5a401838dab24e90b596507464041bf1fbc47
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/netcoredbg/default.nix  |  7 ++++---
 pkgs/development/tools/misc/netcoredbg/limits.patch | 12 ++++++++++++
 2 files changed, 16 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/tools/misc/netcoredbg/limits.patch

diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
index cb0c1cdc8ec7..c57b421dbef3 100644
--- a/pkgs/development/tools/misc/netcoredbg/default.nix
+++ b/pkgs/development/tools/misc/netcoredbg/default.nix
@@ -1,7 +1,7 @@
 { lib, clangStdenv, stdenvNoCC, cmake, fetchFromGitHub, dotnetCorePackages, buildDotnetModule }:
 let
   pname = "netcoredbg";
-  version = "1.2.0-825";
+  version = "2.0.0-895";
 
   # according to CMakeLists.txt, this should be 3.1 even when building for .NET 5
   coreclr-version = "3.1.19";
@@ -12,18 +12,19 @@ let
     sha256 = "o1KafmXqNjX9axr6sSxPKrfUX0e+b/4ANiVQt4T2ybw=";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_5_0;
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = pname;
     rev = version;
-    sha256 = "JQhDI1+bVbOIFNkXixZnFB/5+dzqCbInR0zJvykcFCg=";
+    sha256 = "sha256-zOfChuNjD6py6KD1AmN5DgCGxD2YNH9gTyageoiN8PU=";
   };
 
   unmanaged = clangStdenv.mkDerivation rec {
     inherit src pname version;
 
+    patches = [ ./limits.patch ];
     nativeBuildInputs = [ cmake dotnet-sdk ];
 
     hardeningDisable = [ "strictoverflow" ];
diff --git a/pkgs/development/tools/misc/netcoredbg/limits.patch b/pkgs/development/tools/misc/netcoredbg/limits.patch
new file mode 100644
index 000000000000..8a2dcced32c5
--- /dev/null
+++ b/pkgs/development/tools/misc/netcoredbg/limits.patch
@@ -0,0 +1,12 @@
+diff --git a/src/debugger/frames.cpp b/src/debugger/frames.cpp
+index 534936b..21366f9 100644
+--- a/src/debugger/frames.cpp
++++ b/src/debugger/frames.cpp
+@@ -9,6 +9,7 @@
+ #include "utils/platform.h"
+ #include "utils/logger.h"
+ #include "utils/torelease.h"
++#include <limits>
+ 
+ namespace netcoredbg
+ {
