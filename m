From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update Vulkan, SPIR-V, glslang and shaderc
Date: Sun, 13 Sep 2020 12:02:41 +0000
Message-ID: <94049.rc487521061@nixpkgs.nixlore.dev>
In-Reply-To: <94049.rc487031782@nixpkgs.nixlore.dev>
References: <94049@nixpkgs.nixlore.dev> <94049.rc487031782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94049#discussion_r487521061
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-tools/default.nix b/pkgs/tools/graphics/vulkan-tools/default.nix
> @@ -1,22 +1,31 @@
> [...]
> +  libraryPath = lib.strings.makeLibraryPath [ vulkan-loader ];
> +
> +  dontPatchELF = true;
> +
> +  cmakeFlags = [
> +    "-DBUILD_ICD=OFF"
> +    "-DGLSLANG_INSTALL_DIR=${glslang}"
> +    "-DCMAKE_INSTALL_RPATH=${libraryPath}"

I added this because libvulkan is loaded using dlopen by vulkaninfo. I'm not sure if I should add it to propagateBuildInputs instead?
