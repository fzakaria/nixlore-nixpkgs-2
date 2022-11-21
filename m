From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] More on cling patch
Date: Mon, 21 Nov 2022 00:25:30 +0000
Message-ID: <202114.patch.d7b1cb48aa8d@nixpkgs.nixlore.dev>
In-Reply-To: <202114@nixpkgs.nixlore.dev>
References: <202114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202114/commits/d7b1cb48aa8d150f9954a9cce99e95a799b8fd4c
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/cling/use-patched-llvm.patch | 34 +++++++++----------
 1 file changed, 16 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/interpreters/cling/use-patched-llvm.patch b/pkgs/development/interpreters/cling/use-patched-llvm.patch
index 34c3bdb43876..dc2ee1536997 100644
--- a/pkgs/development/interpreters/cling/use-patched-llvm.patch
+++ b/pkgs/development/interpreters/cling/use-patched-llvm.patch
@@ -2,33 +2,31 @@ diff --git a/tools/cling/lib/Interpreter/CMakeLists.txt b/tools/cling/lib/Interp
 index 75396717..6a617ab4 100644
 --- a/tools/cling/lib/Interpreter/CMakeLists.txt
 +++ b/tools/cling/lib/Interpreter/CMakeLists.txt
-@@ -344,3 +344,29 @@ add_custom_command(OUTPUT ${CMAKE_CURRENT_BINARY_DIR}/cling-compiledata.h
+@@ -344,3 +344,25 @@ add_custom_command(OUTPUT ${CMAKE_CURRENT_BINARY_DIR}/cling-compiledata.h
 
  add_file_dependencies(${CMAKE_CURRENT_SOURCE_DIR}/CIFactory.cpp
                        ${CMAKE_CURRENT_BINARY_DIR}/cling-compiledata.h)
 +
 +# If LLVM is external, but Clang is builtin, we must use some files
 +# from patched (builtin) version of LLVM
-+if ((NOT builtin_llvm) AND builtin_clang)
-+  set(FixInclude "${CMAKE_SOURCE_DIR}/interpreter/llvm/include")
++set(FixInclude "${CMAKE_SOURCE_DIR}/interpreter/llvm/include")
 +
-+  get_property(P SOURCE IncrementalJIT.cpp PROPERTY INCLUDE_DIRECTORIES)
-+  list(INSERT P 0 ${FixInclude})
-+  set_property(SOURCE IncrementalJIT.cpp PROPERTY INCLUDE_DIRECTORIES "${P}")
++get_property(P SOURCE IncrementalJIT.cpp PROPERTY INCLUDE_DIRECTORIES)
++list(INSERT P 0 ${FixInclude})
++set_property(SOURCE IncrementalJIT.cpp PROPERTY INCLUDE_DIRECTORIES "${P}")
 +
-+  get_property(P SOURCE IncrementalExecutor.cpp PROPERTY INCLUDE_DIRECTORIES)
-+  list(INSERT P 0 ${FixInclude})
-+  set_property(SOURCE IncrementalExecutor.cpp PROPERTY INCLUDE_DIRECTORIES "${P}")
++get_property(P SOURCE IncrementalExecutor.cpp PROPERTY INCLUDE_DIRECTORIES)
++list(INSERT P 0 ${FixInclude})
++set_property(SOURCE IncrementalExecutor.cpp PROPERTY INCLUDE_DIRECTORIES "${P}")
 +
-+  get_property(P SOURCE Interpreter.cpp PROPERTY INCLUDE_DIRECTORIES)
-+  list(INSERT P 0 ${FixInclude})
-+  set_property(SOURCE Interpreter.cpp PROPERTY INCLUDE_DIRECTORIES "${P}")
++get_property(P SOURCE Interpreter.cpp PROPERTY INCLUDE_DIRECTORIES)
++list(INSERT P 0 ${FixInclude})
++set_property(SOURCE Interpreter.cpp PROPERTY INCLUDE_DIRECTORIES "${P}")
 +
-+  get_property(P SOURCE Transaction.cpp PROPERTY INCLUDE_DIRECTORIES)
-+  list(INSERT P 0 ${FixInclude})
-+  set_property(SOURCE Transaction.cpp PROPERTY INCLUDE_DIRECTORIES "${P}")
++get_property(P SOURCE Transaction.cpp PROPERTY INCLUDE_DIRECTORIES)
++list(INSERT P 0 ${FixInclude})
++set_property(SOURCE Transaction.cpp PROPERTY INCLUDE_DIRECTORIES "${P}")
 +
-+  get_property(P SOURCE TransactionUnloader.cpp PROPERTY INCLUDE_DIRECTORIES)
-+  list(INSERT P 0 ${FixInclude})
-+  set_property(SOURCE TransactionUnloader.cpp PROPERTY INCLUDE_DIRECTORIES "${P}")
++get_property(P SOURCE TransactionUnloader.cpp PROPERTY INCLUDE_DIRECTORIES)
++list(INSERT P 0 ${FixInclude})
 +endif()
