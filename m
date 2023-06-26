From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acc: init at 1.60
Date: Mon, 26 Jun 2023 00:47:05 +0000
Message-ID: <239846.patch.6950274c7bcb@nixpkgs.nixlore.dev>
In-Reply-To: <239846@nixpkgs.nixlore.dev>
References: <239846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239846/commits/6950274c7bcbdf35fd68bd7d7b9f4e32ea22bb5d
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                         |  7 +++++
 pkgs/by-name/ac/acc/disable-static.patch | 31 ++++++++++++++++++
 pkgs/by-name/ac/acc/package.nix          | 40 ++++++++++++++++++++++++
 3 files changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/ac/acc/disable-static.patch
 create mode 100644 pkgs/by-name/ac/acc/package.nix

diff --git a/lib/licenses.nix b/lib/licenses.nix
index ad6922498ab4..3bce847b03c4 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -38,6 +38,13 @@ in mkLicense lset) ({
     redistributable = false;
   };
 
+  activision = {
+    # https://doomwiki.org/wiki/Raven_source_code_licensing
+    fullName = "Activision EULA";
+    url = "https://www.doomworld.com/eternity/activision_eula.txt";
+    free = false;
+  };
+
   afl20 = {
     spdxId = "AFL-2.0";
     fullName = "Academic Free License v2.0";
diff --git a/pkgs/by-name/ac/acc/disable-static.patch b/pkgs/by-name/ac/acc/disable-static.patch
new file mode 100644
index 000000000000..5c64e1524889
--- /dev/null
+++ b/pkgs/by-name/ac/acc/disable-static.patch
@@ -0,0 +1,31 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 3d9ad07..2f3b4b5 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -2,26 +2,6 @@ cmake_minimum_required(VERSION 2.4)
+ 
+ project(acc)
+ 
+-if(MSVC)
+-	# Create list of _FLAGS variables
+-	foreach(FLAGS_SUFFIX "" _DEBUG _RELEASE _MINSIZEREL _RELWITHDEBINFO)
+-		set(FLAGS_VARIABLES ${FLAGS_VARIABLES} CMAKE_C_FLAGS${FLAGS_SUFFIX} CMAKE_CXX_FLAGS${FLAGS_SUFFIX})
+-	endforeach()
+-
+-	# Change compiler flags to use static runtime
+-	foreach(FLAGS_VARIABLE ${FLAGS_VARIABLES})
+-		if(${FLAGS_VARIABLE} MATCHES "/MD")
+-			string(REGEX REPLACE "/MD" "/MT" ${FLAGS_VARIABLE} "${${FLAGS_VARIABLE}}")
+-		endif()
+-	endforeach()
+-endif()
+-
+-if (NOT APPLE AND NOT MSVC)
+-	# use static runtimes on Linux and MinGW
+-	set(CMAKE_C_STANDARD_LIBRARIES "${CMAKE_C_STANDARD_LIBRARIES} -static -static-libgcc -static-libstdc++")
+-	set(CMAKE_CXX_STANDARD_LIBRARIES "${CMAKE_CXX_STANDARD_LIBRARIES} -static -static-libgcc -static-libstdc++")
+-	set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -static -static-libgcc -static-libstdc++")
+-endif()
+ 
+ add_executable(acc
+ 	acc.c
diff --git a/pkgs/by-name/ac/acc/package.nix b/pkgs/by-name/ac/acc/package.nix
new file mode 100644
index 000000000000..a74227284a90
--- /dev/null
+++ b/pkgs/by-name/ac/acc/package.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "acc";
+  version = "1.60";
+
+  src = fetchFromGitHub {
+    owner = "zdoom";
+    repo = "acc";
+    rev = finalAttrs.version;
+    hash = "sha256-HGF4O4LcMDY4f/ZuBbkvx5Wd86+8Ict624eKTJ88/rQ=";
+  };
+
+  patches = [
+    # Don't force static builds
+    ./disable-static.patch
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D acc $out/bin/acc
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "ACS script compiler for use with ZDoom and Hexen";
+    homepage = "https://zdoom.org/wiki/ACC";
+    license = licenses.activision;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = platforms.all;
+    mainProgram = "acc";
+  };
+})
