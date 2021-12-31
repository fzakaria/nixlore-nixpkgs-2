From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] realesrgan-ncnn-vulkan: init at 0.1.3.2
Date: Fri, 31 Dec 2021 13:45:06 +0000
Message-ID: <152474.rc777007616@nixpkgs.nixlore.dev>
In-Reply-To: <152474.patch.260bdcf048b9@nixpkgs.nixlore.dev>
References: <152474@nixpkgs.nixlore.dev> <152474.patch.260bdcf048b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152474#discussion_r777007616
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix b/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "xinntao";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-eLAIlOl1sUxijeVPFG+NscZGxDdtrQqVkMuxhegESHk=";
> +  } + /src;
> +

```suggestion

  patches = [ ./cmakelists.patch ];
```

This patch seems to at least start the build process:

```diff
diff --git a/CMakeLists.txt b/CMakeLists.txt
index a234caa..2517b8e 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -114,7 +114,10 @@ if(USE_SYSTEM_NCNN)
             include("${GLSLANG_TARGET_DIR}/HLSLTargets.cmake")
         endif()
         include("${GLSLANG_TARGET_DIR}/glslangTargets.cmake")
+	include("${GLSLANG_TARGET_DIR}/SPIRV-Tools/SPIRV-ToolsTarget.cmake")
+	include("${GLSLANG_TARGET_DIR}/SPIRV-Tools-opt/SPIRV-Tools-optTargets.cmake")
         include("${GLSLANG_TARGET_DIR}/SPIRVTargets.cmake")
+	include("${NCNN_TARGET_DIR}/ncnn/ncnn.cmake")
 
         if (NOT TARGET glslang OR NOT TARGET SPIRV)
             message(WARNING "glslang or SPIRV target not found! USE_SYSTEM_NCNN will be turned off.")
```
