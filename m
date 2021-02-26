From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CEmu is broken
Date: Fri, 26 Feb 2021 21:14:12 +0000
Message-ID: <114509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114509
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
CEmu doesn't build on master. When that's fixed, it segfaults.

**To Reproduce**
Steps to reproduce the behavior:
1. Create `pkgs/applications/science/math/cemu/fix-includes.patch`:
```
From fd72766acfdde9e71ed70ae4c5441cf8cdff7b69 Mon Sep 17 00:00:00 2001
From: Adrien Bertrand <bertrand.adrien@gmail.com>
Date: Sat, 16 May 2020 19:17:09 -0400
Subject: [PATCH] cleanup and fix header inclusion on some toolchains.

---
 src/BinaryFile.cpp                       | 2 ++
 src/TIModel.cpp                          | 2 ++
 src/TIVarFile.cpp                        | 2 ++
 src/TIVarType.cpp                        | 2 ++
 src/TIVarTypes.cpp                       | 1 -
 src/TypeHandlers/DummyHandler.cpp        | 2 ++
 src/TypeHandlers/STH_DataAppVar.cpp      | 2 ++
 src/TypeHandlers/STH_ExactFraction.cpp   | 3 ++-
 src/TypeHandlers/STH_ExactFractionPi.cpp | 3 ++-
 src/TypeHandlers/STH_ExactPi.cpp         | 3 ++-
 src/TypeHandlers/STH_ExactRadical.cpp    | 2 ++
 src/TypeHandlers/STH_FP.cpp              | 4 ++--
 src/TypeHandlers/STH_PythonAppVar.cpp    | 2 +-
 src/TypeHandlers/TH_GenericAppVar.cpp    | 2 +-
 src/TypeHandlers/TH_GenericComplex.cpp   | 2 +-
 src/TypeHandlers/TH_GenericList.cpp      | 2 ++
 src/TypeHandlers/TH_GenericReal.cpp      | 2 +-
 src/TypeHandlers/TH_Matrix.cpp           | 2 ++
 src/TypeHandlers/TH_TempEqu.cpp          | 2 ++
 src/TypeHandlers/TH_Tokenized.cpp        | 1 +
 20 files changed, 33 insertions(+), 10 deletions(-)

diff --git a/src/BinaryFile.cpp b/src/BinaryFile.cpp
index 64b5144..1d6037e 100644
--- a/src/BinaryFile.cpp
+++ b/gui/qt/tivarslib/BinaryFile.cpp
@@ -8,6 +8,8 @@
 #include "BinaryFile.h"
 #include "tivarslib_utils.h"
 
+#include <stdexcept>
+
 namespace tivars
 {
 
diff --git a/src/TIModel.cpp b/src/TIModel.cpp
index ab0890e..8d90f45 100644
--- a/src/TIModel.cpp
+++ b/gui/qt/tivarslib/TIModel.cpp
@@ -8,6 +8,8 @@
 #include "TIModel.h"
 #include "TIModels.h"
 
+#include <stdexcept>
+
 namespace tivars
 {
     
diff --git a/src/TIVarFile.cpp b/src/TIVarFile.cpp
index bd4c606..4ca8bcc 100644
--- a/src/TIVarFile.cpp
+++ b/gui/qt/tivarslib/TIVarFile.cpp
@@ -8,6 +8,8 @@
 #include "TIVarFile.h"
 #include "tivarslib_utils.h"
 #include "TIModels.h"
+
+#include <stdexcept>
 #include <numeric>
 #include <regex>
 
diff --git a/src/TIVarType.cpp b/src/TIVarType.cpp
index 441c030..76e501b 100644
--- a/src/TIVarType.cpp
+++ b/gui/qt/tivarslib/TIVarType.cpp
@@ -8,6 +8,8 @@
 #include "TIVarType.h"
 #include "TIVarTypes.h"
 
+#include <stdexcept>
+
 namespace tivars
 {
     /*** "Constructors" ***/
diff --git a/src/TypeHandlers/DummyHandler.cpp b/src/TypeHandlers/DummyHandler.cpp
index 91bca1a..f12a044 100644
--- a/src/TypeHandlers/DummyHandler.cpp
+++ b/gui/qt/tivarslib/TypeHandlers/DummyHandler.cpp
@@ -8,6 +8,8 @@
 #include "../CommonTypes.h"
 #include "TypeHandlers.h"
 
+#include <stdexcept>
+
 namespace tivars
 {
 
diff --git a/src/TypeHandlers/STH_DataAppVar.cpp b/src/TypeHandlers/STH_DataAppVar.cpp
index 47d2dcc..4df8984 100644
--- a/src/TypeHandlers/STH_DataAppVar.cpp
+++ b/gui/qt/tivarslib/TypeHandlers/STH_DataAppVar.cpp
@@ -7,6 +7,8 @@
 
 #include "TypeHandlers.h"
 #include "../tivarslib_utils.h"
+
+#include <stdexcept>
 #include <regex>
 
 namespace tivars
diff --git a/src/TypeHandlers/STH_ExactFraction.cpp b/src/TypeHandlers/STH_ExactFraction.cpp
index 544da88..5d96db3 100644
--- a/src/TypeHandlers/STH_ExactFraction.cpp
+++ b/gui/qt/tivarslib/TypeHandlers/STH_ExactFraction.cpp
@@ -7,7 +7,8 @@
 
 #include "TypeHandlers.h"
 #include "../tivarslib_utils.h"
-#include <regex>
+
+#include <stdexcept>
 
 namespace tivars
 {
diff --git a/src/TypeHandlers/STH_ExactFractionPi.cpp b/src/TypeHandlers/STH_ExactFractionPi.cpp
index f4f090a..788d19f 100644
--- a/src/TypeHandlers/STH_ExactFractionPi.cpp
+++ b/gui/qt/tivarslib/TypeHandlers/STH_ExactFractionPi.cpp
@@ -7,7 +7,8 @@
 
 #include "TypeHandlers.h"
 #include "../tivarslib_utils.h"
-#include <regex>
+
+#include <stdexcept>
 
 namespace tivars
 {
diff --git a/src/TypeHandlers/STH_ExactPi.cpp b/src/TypeHandlers/STH_ExactPi.cpp
index b0fb2f4..410b281 100644
--- a/src/TypeHandlers/STH_ExactPi.cpp
+++ b/gui/qt/tivarslib/TypeHandlers/STH_ExactPi.cpp
@@ -7,7 +7,8 @@
 
 #include "TypeHandlers.h"
 #include "../tivarslib_utils.h"
-#include <regex>
+
+#include <stdexcept>
 
 namespace tivars
 {
diff --git a/src/TypeHandlers/STH_ExactRadical.cpp b/src/TypeHandlers/STH_ExactRadical.cpp
index ab7abd4..825b62a 100644
--- a/src/TypeHandlers/STH_ExactRadical.cpp
+++ b/gui/qt/tivarslib/TypeHandlers/STH_ExactRadical.cpp
@@ -8,5 +8,7 @@
 #include "TypeHandlers.h"
 #include "../tivarslib_utils.h"
+
+#include <stdexcept>
 #include <regex>
 
 namespace tivars
diff --git a/src/TypeHandlers/STH_FP.cpp b/src/TypeHandlers/STH_FP.cpp
index c6b5edb..77cbf8d 100644
--- a/src/TypeHandlers/STH_FP.cpp
+++ b/gui/qt/tivarslib/TypeHandlers/STH_FP.cpp
@@ -8,8 +8,8 @@
 // TODO : check if the models have different exponent offsets
 
 #include "TypeHandlers.h"
-#include "../tivarslib_utils.h"
-#include <regex>
+
+#include <stdexcept>
 
 static bool parseSign(std::string::const_iterator &i, const std::string::const_iterator &e) {
     bool sign = false;
diff --git a/src/TypeHandlers/STH_PythonAppVar.cpp b/src/TypeHandlers/STH_PythonAppVar.cpp
index 494671f..4f48661 100644
--- a/src/TypeHandlers/STH_PythonAppVar.cpp
+++ b/gui/qt/tivarslib/TypeHandlers/STH_PythonAppVar.cpp
@@ -6,8 +6,8 @@
  */
 
 #include "TypeHandlers.h"
-#include "../tivarslib_utils.h"
 
+#include <stdexcept>
 #include <cstring>
 
 // TODO: handle filename stuff
diff --git a/src/TypeHandlers/TH_GenericAppVar.cpp b/src/TypeHandlers/TH_GenericAppVar.cpp
index 5610672..26585ec 100644
--- a/src/TypeHandlers/TH_GenericAppVar.cpp
+++ b/gui/qt/tivarslib/TypeHandlers/TH_GenericAppVar.cpp
@@ -6,8 +6,8 @@
  */
 
 #include "TypeHandlers.h"
-#include "../tivarslib_utils.h"
 
+#include <stdexcept>
 #include <cstring>
 
 namespace tivars
diff --git a/src/TypeHandlers/TH_GenericComplex.cpp b/src/TypeHandlers/TH_GenericComplex.cpp
index d7accd3..19adbaa 100644
--- a/src/TypeHandlers/TH_GenericComplex.cpp
+++ b/gui/qt/tivarslib/TypeHandlers/TH_GenericComplex.cpp
@@ -6,8 +6,8 @@
  */
 
 #include "TypeHandlers.h"
-#include "../tivarslib_utils.h"
 
+#include <stdexcept>
 #include <regex>
 #include <unordered_map>
 
diff --git a/src/TypeHandlers/TH_GenericList.cpp b/src/TypeHandlers/TH_GenericList.cpp
index 23fa048..eb518ec 100644
--- a/src/TypeHandlers/TH_GenericList.cpp
+++ b/gui/qt/tivarslib/TypeHandlers/TH_GenericList.cpp
@@ -9,6 +9,8 @@
 #include "../tivarslib_utils.h"
 #include "../TIVarTypes.h"
 
+#include <stdexcept>
+
 namespace tivars
 {
     // TODO: also make it detect the type correctly...
diff --git a/src/TypeHandlers/TH_GenericReal.cpp b/src/TypeHandlers/TH_GenericReal.cpp
index 5502500..418b91c 100644
--- a/src/TypeHandlers/TH_GenericReal.cpp
+++ b/gui/qt/tivarslib/TypeHandlers/TH_GenericReal.cpp
@@ -6,8 +6,8 @@
  */
 
 #include "TypeHandlers.h"
-#include "../tivarslib_utils.h"
 
+#include <stdexcept>
 #include <unordered_map>
 
 namespace tivars
diff --git a/src/TypeHandlers/TH_Matrix.cpp b/src/TypeHandlers/TH_Matrix.cpp
index e06cf03..d98ccf8 100644
--- a/src/TypeHandlers/TH_Matrix.cpp
+++ b/gui/qt/tivarslib/TypeHandlers/TH_Matrix.cpp
@@ -8,6 +8,8 @@
 #include "TypeHandlers.h"
 #include "../tivarslib_utils.h"
 
+#include <stdexcept>
+
 namespace tivars
 {
 
diff --git a/src/TypeHandlers/TH_TempEqu.cpp b/src/TypeHandlers/TH_TempEqu.cpp
index 8c47dcb..d0b300a 100644
--- a/src/TypeHandlers/TH_TempEqu.cpp
+++ b/gui/qt/tivarslib/TypeHandlers/TH_TempEqu.cpp
@@ -6,6 +6,8 @@
  */
 
 #include "TypeHandlers.h"
+
+#include <stdexcept>
 #include <cstring>
 
 namespace tivars
diff --git a/src/TypeHandlers/TH_Tokenized.cpp b/src/TypeHandlers/TH_Tokenized.cpp
index 20d58f5..bcaf549 100644
--- a/src/TypeHandlers/TH_Tokenized.cpp
+++ b/gui/qt/tivarslib/TypeHandlers/TH_Tokenized.cpp
@@ -13,5 +13,6 @@
 #include <QtCore/QFile>
 
+#include <stdexcept>
 #include <unordered_map>
 #include <iostream>
 #include <regex>
```
2. Add the following lines to `pkgs/applications/science/math/cemu/default.nix`:
```
  patches = [
    ./fix-includes.patch
  ];
```
3. `nix-build -A cemu`
4. `result/bin/CEmu`
5. Segmentation fault (core dumped)

**Notify maintainers**
@luc65r

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.92, NixOS, 21.05pre270709.6b1057b452c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(kuba): `"nixpkgs-21.03pre267490.65211f5afcc"`
 - channels(root): `"nixos-21.05pre270709.6b1057b452c"`
 - nixpkgs: `/home/kuba/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: cemu
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114509
