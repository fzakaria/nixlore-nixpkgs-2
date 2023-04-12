From: "mjjs" <mjjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imgui: Code using Imgui fails to compile when using platform backend imports
Date: Wed, 12 Apr 2023 18:23:01 +0000
Message-ID: <225791.c1505733218@nixpkgs.nixlore.dev>
In-Reply-To: <225791@nixpkgs.nixlore.dev>
References: <225791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225791#issuecomment-1505733218
X-GitHub-Login: mjjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an example patch that fixes the imports for the backends used in the linked example:
```patch
From 21b2f25c18ec056a050d8a52b4921188401e9491 Mon Sep 17 00:00:00 2001
From: mjjs <mjjs@example.com>
Date: Tue, 11 Apr 2023 21:42:43 +0300
Subject: [PATCH] fix imports

---
 backends/imgui_impl_opengl3.cpp | 4 ++--
 backends/imgui_impl_opengl3.h   | 2 +-
 backends/imgui_impl_sdl2.cpp    | 4 ++--
 backends/imgui_impl_sdl2.h      | 2 +-
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/backends/imgui_impl_opengl3.cpp b/backends/imgui_impl_opengl3.cpp
index 7bf26e66..84050aaf 100644
--- a/backends/imgui_impl_opengl3.cpp
+++ b/backends/imgui_impl_opengl3.cpp
@@ -95,8 +95,8 @@
 #define _CRT_SECURE_NO_WARNINGS
 #endif
 
-#include "imgui.h"
-#include "imgui_impl_opengl3.h"
+#include <imgui/imgui.h>
+#include <imgui/backends/imgui_impl_opengl3.h>
 #include <stdio.h>
 #if defined(_MSC_VER) && _MSC_VER <= 1500 // MSVC 2008 or earlier
 #include <stddef.h>     // intptr_t
diff --git a/backends/imgui_impl_opengl3.h b/backends/imgui_impl_opengl3.h
index 3a95f052..2e6cccbe 100644
--- a/backends/imgui_impl_opengl3.h
+++ b/backends/imgui_impl_opengl3.h
@@ -18,7 +18,7 @@
 //  Only override if your GL version doesn't handle this GLSL version. See GLSL version table at the top of imgui_impl_opengl3.cpp.
 
 #pragma once
-#include "imgui.h"      // IMGUI_IMPL_API
+#include <imgui/imgui.h>      // IMGUI_IMPL_API
 
 // Backend API
 IMGUI_IMPL_API bool     ImGui_ImplOpenGL3_Init(const char* glsl_version = nullptr);
diff --git a/backends/imgui_impl_sdl2.cpp b/backends/imgui_impl_sdl2.cpp
index 8ba4be2f..2f53739f 100644
--- a/backends/imgui_impl_sdl2.cpp
+++ b/backends/imgui_impl_sdl2.cpp
@@ -72,8 +72,8 @@
 //  2017-08-25: Inputs: MousePos set to -FLT_MAX,-FLT_MAX when mouse is unavailable/missing (instead of -1,-1).
 //  2016-10-15: Misc: Added a void* user_data parameter to Clipboard function handlers.
 
-#include "imgui.h"
-#include "imgui_impl_sdl2.h"
+#include <imgui/imgui.h>
+#include <imgui/backends/imgui_impl_sdl2.h>
 
 // Clang warnings with -Weverything
 #if defined(__clang__)
diff --git a/backends/imgui_impl_sdl2.h b/backends/imgui_impl_sdl2.h
index 8dcabac1..2b2471f9 100644
--- a/backends/imgui_impl_sdl2.h
+++ b/backends/imgui_impl_sdl2.h
@@ -16,7 +16,7 @@
 // Read online: https://github.com/ocornut/imgui/tree/master/docs
 
 #pragma once
-#include "imgui.h"      // IMGUI_IMPL_API
+#include <imgui/imgui.h>      // IMGUI_IMPL_API
 
 struct SDL_Window;
 struct SDL_Renderer;
-- 
2.39.2
```
But this still does not fix the problem of how to import the .cpp files when compiling something with these backends.

It looks like the approach you mentioned about setting `IMGUI_DIR` is the most sensible way to do the compilation. I wasn't aware that it's possible to get the store path of an installed package in such way in a nix file, thanks for this. I'm not sure if there is anything to fix here now. I think this could be closed, let me know what you think.
