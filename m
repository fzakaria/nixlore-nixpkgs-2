From: "Henri Rosten" <henri.rosten@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr_2: fix IlmImf test timeout
Date: Fri, 30 Jun 2023 05:57:01 +0000
Message-ID: <240660.patch.2676e7270bd9@nixpkgs.nixlore.dev>
In-Reply-To: <240660@nixpkgs.nixlore.dev>
References: <240660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240660/commits/2676e7270bd96d0396ad27060ad0aac3c813fe86
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Henri Rosten <henri.rosten@unikie.com>
---
 pkgs/development/libraries/openexr/default.nix  |  4 ++++
 .../libraries/openexr/split-IlmImf-tests.patch  | 17 +++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/libraries/openexr/split-IlmImf-tests.patch

diff --git a/pkgs/development/libraries/openexr/default.nix b/pkgs/development/libraries/openexr/default.nix
index 38e0fadd0738..855e2ddfca95 100644
--- a/pkgs/development/libraries/openexr/default.nix
+++ b/pkgs/development/libraries/openexr/default.nix
@@ -39,6 +39,10 @@ stdenv.mkDerivation rec {
     # Backport gcc-13 fix:
     #   https://github.com/AcademySoftwareFoundation/openexr/pull/1264
     ./gcc-13.patch
+
+    # Split IlmImfTest to avoid ctest timeout:
+    #   https://github.com/NixOS/nixpkgs/pull/234754#issuecomment-1611387839
+    ./split-IlmImf-tests.patch
   ];
 
   # tests are determined to use /var/tmp on unix
diff --git a/pkgs/development/libraries/openexr/split-IlmImf-tests.patch b/pkgs/development/libraries/openexr/split-IlmImf-tests.patch
new file mode 100644
index 000000000000..6746fab60a5f
--- /dev/null
+++ b/pkgs/development/libraries/openexr/split-IlmImf-tests.patch
@@ -0,0 +1,17 @@
+
+# Split IlmImfTest per test SUITE to avoid ctest timeout.
+# For reference:
+# https://github.com/AcademySoftwareFoundation/openexr/blob/983fed9fe11393b8fabea65fa2582af69fb91e63/OpenEXR/IlmImfTest/main.cpp#L287
+diff --git a/OpenEXR/IlmImfTest/CMakeLists.txt b/OpenEXR/IlmImfTest/CMakeLists.txt
+index 60c88afd..192a3f13 100644
+--- a/OpenEXR/IlmImfTest/CMakeLists.txt
++++ b/OpenEXR/IlmImfTest/CMakeLists.txt
+@@ -72,4 +72,7 @@ set_target_properties(IlmImfTest PROPERTIES
+ if(WIN32 AND (BUILD_SHARED_LIBS OR OPENEXR_BUILD_BOTH_STATIC_SHARED))
+   target_compile_definitions(IlmImfTest PRIVATE OPENEXR_DLL)
+ endif()
+-add_test(NAME OpenEXR.IlmImf COMMAND $<TARGET_FILE:IlmImfTest>)
++add_test(NAME OpenEXR.IlmImf_basic COMMAND $<TARGET_FILE:IlmImfTest> basic)
++add_test(NAME OpenEXR.IlmImf_core COMMAND $<TARGET_FILE:IlmImfTest> core)
++add_test(NAME OpenEXR.IlmImf_deep COMMAND $<TARGET_FILE:IlmImfTest> deep)
++add_test(NAME OpenEXR.IlmImf_multi COMMAND $<TARGET_FILE:IlmImfTest> multi)
