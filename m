From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcpelauncher: init at 0.9.0
Date: Thu, 18 May 2023 20:11:31 +0000
Message-ID: <232256.c1553589756@nixpkgs.nixlore.dev>
In-Reply-To: <232256@nixpkgs.nixlore.dev>
References: <232256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232256#issuecomment-1553589756
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem: I've added a patch
```patch
diff --git a/ext/glfw.cmake b/ext/glfw.cmake
index 5487f32..feeb89f 100644
--- a/ext/glfw.cmake
+++ b/ext/glfw.cmake
@@ -1,18 +1,2 @@
-include(FetchContent)
-
-set(GLFW_BUILD_DOCS OFF CACHE BOOL "" FORCE)
-set(GLFW_BUILD_TESTS OFF CACHE BOOL "" FORCE)
-set(GLFW_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
-set(GLFW_INSTALL OFF CACHE BOOL "" FORCE)
-
-FetchContent_Declare(
-        glfw3_ext
-        URL "https://github.com/minecraft-linux/glfw/archive/fce9121962bc0a21c39e2d6f8e08bad30c566c72.zip"
-)
-
-FetchContent_GetProperties(glfw3_ext)
-if(NOT glfw3_ext_POPULATED)
-  FetchContent_Populate(glfw3_ext)
-  add_subdirectory(${glfw3_ext_SOURCE_DIR} ${glfw3_ext_BINARY_DIR})
-endif()
-add_library(glfw3 ALIAS glfw)
\ No newline at end of file
+add_library(glfw3 INTERFACE IMPORTED)
+#add_library(glfw3 ALIAS glfw)
```
And `glfw` to `buildInputs` (also `qt5.qttools` for some reasons), so it should be linked together (definition in https://github.com/minecraft-linux/game-window/blob/51da20b8ad2cf946c5428e8564f9fc2e9ae2ca4b/CMakeLists.txt#L20). However, ld throws a lot of `undefined reference to` that I've checked carefully in `/nix/store/<pkgs.glfw>/include/GLFW`. They are there. I don't know if it's because I don't understand cmake or something.
