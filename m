From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {waifu2x,realcugan}-ncnn-vulkan: init at 20220419 and 20220318
Date: Sat, 23 Jul 2022 16:43:24 +0000
Message-ID: <182551.rc928142313@nixpkgs.nixlore.dev>
In-Reply-To: <182551.rc928134334@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev> <182551.rc928134334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551#discussion_r928142313
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix b/pkgs/tools/graphics/realcugan-ncnn-vulkan/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    sha256 = "sha256-pmh73rBRLRpHy0uNgiAM9Y04GGEhEbR5M13oTf1kOYI=";
> +  };
> +  sourceRoot = "source/src";
> +
> +  patches = [
> +    # Fixes missing target SPIRV-Tools-opt
> +    ./cmakelists.patch
> +    # Load models from $out/share/models instead of $out/bin

Using `$out/opt` feels a little hacky. I couldn’t find anything else in nixpkgs that did that.

The following approach is a bit more work. It updates the patches to define and use `WAIFU2X_MODELDIR` and then sets it in `cmake` based on `CMAKE_INSTALL_DATAROOTDIR`. I then include `"-DCMAKE_INSTALL_DATAROOTDIR=${placeholder "out"}/share"` in the `cmakeFlags` in the derivation.

I looked at this approach because it might be something upstream would accept as a patch. If it could be upstreamed, that would eliminate the maintenance burden of maintaining a separate patch.
```patch
diff --git a/main.cpp b/main.cpp
index fa10e6f..77f5d8f 100644
--- a/main.cpp
+++ b/main.cpp
@@ -470,7 +470,11 @@ int main(int argc, char** argv)
     int noise = 0;
     int scale = 2;
     std::vector<int> tilesize;
+#ifdef WAIFU2X_MODELDIR
+    path_t model = PATHSTR(WAIFU2X_MODELDIR);
+#else
     path_t model = PATHSTR("models-cunet");
+#endif
     std::vector<int> gpuid;
     int jobs_load = 1;
     std::vector<int> jobs_proc;
```
```patch
diff --git a/CMakeLists.txt b/CMakeLists.txt
index 6b73e42..95a7efd 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -68,6 +68,8 @@ if(USE_SYSTEM_NCNN)
             include("${GLSLANG_TARGET_DIR}/HLSLTargets.cmake")
         endif()
         include("${GLSLANG_TARGET_DIR}/glslangTargets.cmake")
+        include("${GLSLANG_TARGET_DIR}/SPIRV-Tools/SPIRV-ToolsTarget.cmake")
+        include("${GLSLANG_TARGET_DIR}/SPIRV-Tools-opt/SPIRV-Tools-optTargets.cmake")
         include("${GLSLANG_TARGET_DIR}/SPIRVTargets.cmake")
 
         if (NOT TARGET glslang OR NOT TARGET SPIRV)
@@ -242,6 +244,10 @@
 waifu2x_add_shader(waifu2x_preproc_tta.comp)
 waifu2x_add_shader(waifu2x_postproc_tta.comp)

+if(DEFINED CMAKE_INSTALL_DATAROOTDIR)
+  add_compile_definitions(WAIFU2X_MODELDIR="${CMAKE_INSTALL_DATAROOTDIR}/models/models-cunet")
+endif()
+
 add_custom_target(generate-spirv DEPENDS ${SHADER_SPV_HEX_FILES})

 add_executable(waifu2x-ncnn-vulkan main.cpp waifu2x.cpp)
```
