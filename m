From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: 2021.2 -> 2022.3.0
Date: Sun, 05 Feb 2023 19:47:54 +0000
Message-ID: <214574.c1418248770@nixpkgs.nixlore.dev>
In-Reply-To: <214574@nixpkgs.nixlore.dev>
References: <214574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214574#issuecomment-1418248770
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch, I'm left with a single protobuf related error.

```patch
diff --git a/thirdparty/CMakeLists.txt b/thirdparty/CMakeLists.txt
index 98067991a7..fda5c37f56 100644
--- a/thirdparty/CMakeLists.txt
+++ b/thirdparty/CMakeLists.txt
@@ -248,7 +248,7 @@ endif()
 
 if(ENABLE_OV_PADDLE_FRONTEND OR ENABLE_OV_ONNX_FRONTEND OR ENABLE_OV_TF_FRONTEND)
     if(ENABLE_SYSTEM_PROTOBUF)
-        set(Protobuf_USE_STATIC_LIBS ON)
+        set(Protobuf_USE_STATIC_LIBS OFF)
         if(CMAKE_VERBOSE_MAKEFILE)
             set(Protobuf_DEBUG ON)
         endif()
@@ -277,9 +277,10 @@ if(ENABLE_OV_PADDLE_FRONTEND OR ENABLE_OV_ONNX_FRONTEND OR ENABLE_OV_TF_FRONTEND
         set(link_type PUBLIC)
         if(ENABLE_SYSTEM_PROTOBUF)
             set(link_type INTERFACE)
-        endif()
-        if(CMAKE_COMPILER_IS_GNUCXX OR OV_COMPILER_IS_CLANG)
-            target_compile_options(${target} ${link_type} -Wno-undef)
+        else()
+            if(CMAKE_COMPILER_IS_GNUCXX OR OV_COMPILER_IS_CLANG)
+                target_compile_options(${target} ${link_type} -Wno-undef)
+            endif()
         endif()
     endforeach()
 endif()
```

```
openvino> CMake Error at thirdparty/CMakeLists.txt:261 (set_property):
openvino>   set_property could not find TARGET protobuf::libprotobuf.  Perhaps it has
openvino>   not yet been created.
