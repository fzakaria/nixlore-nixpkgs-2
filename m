From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_gmic,gmic-qt:_3.2.0_=E2=86=92_3.2.1,_mark_the_l?= =?utf-8?q?atter_as_broken?=
Date: Sun, 19 Feb 2023 23:43:53 +0000
Message-ID: <217187.c1436133524@nixpkgs.nixlore.dev>
In-Reply-To: <217187@nixpkgs.nixlore.dev>
References: <217187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217187#issuecomment-1436133524
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I had to undo their fix PR and make a gmic header indirection, but with this super hacky patch I can once again build gmic-qt with `ENABLE_SYSTEM_GMIC`:

gmic-qt-hack-fix.patch
```diff
diff --git a/CMakeLists.txt b/CMakeLists.txt
index ffd118c..3f2a790 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -290,7 +290,6 @@ if(ENABLE_CURL)
     endif()
 endif()
 
-add_definitions(-Dgmic_core)
 add_definitions(-Dgmic_community)
 add_definitions(-Dcimg_use_abort)
 add_definitions(-Dgmic_is_parallel)
@@ -298,6 +297,9 @@ add_definitions(-Dgmic_gui)
 add_definitions(-Dcimg_use_abort)
 add_definitions(-Dcimg_appname=\"gmic\")
 
+find_path(GMIC_INCLUDE_PATH gmic.h)
+add_definitions(-Dgmic_header=\"${GMIC_INCLUDE_PATH}/gmic.h\")
+
 if (UNIX)
     if(ANDROID)
         add_definitions(-Dcimg_display=0)
@@ -379,6 +381,7 @@ else()
 endif()
 
 if (NOT ENABLE_SYSTEM_GMIC)
+    add_definitions(-Dgmic_core)
     include_directories(${GMIC_PATH})
 endif (NOT ENABLE_SYSTEM_GMIC)
 include_directories(${CMAKE_SOURCE_DIR}/src)
diff --git a/src/gmic.h b/src/gmic.h
new file mode 100644
index 0000000..705fe2e
--- /dev/null
+++ b/src/gmic.h
@@ -0,0 +1,14 @@
+#ifndef gmic_version
+#ifndef gmic_core
+
+#define cimg_library gmic_library
+#define CImg gmic_image
+#define CImgList gmic_list
+
+#include "CImg.h"
+
+#endif // #ifndef gmic_core
+
+#include gmic_header
+
+#endif // #ifndef gmic_version
```
Basically it just includes `CImg.h` before `gmic.h` like it did before c-koi/gmic-qt#168 and redefines the CImg library namespace/classes like `gmic.h` does so that they use the new names

I may PR something upstream (not this hack but something more reasonable), because we are surely not the only ones bit by `ENABLE_SYSTEM_GMIC` being completely busted at the moment for gmic-qt
