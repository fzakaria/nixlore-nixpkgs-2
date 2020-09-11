From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update Vulkan, SPIR-V, glslang and shaderc
Date: Fri, 11 Sep 2020 13:06:49 +0000
Message-ID: <94049.rc487031810@nixpkgs.nixlore.dev>
In-Reply-To: <94049.patch.bda92bfad0f9@nixpkgs.nixlore.dev>
References: <94049@nixpkgs.nixlore.dev> <94049.patch.bda92bfad0f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94049#discussion_r487031810
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-tools/default.nix b/pkgs/tools/graphics/vulkan-tools/default.nix
> @@ -1,22 +1,31 @@
> [...]
>  
> -  cmakeFlags = [ "-DBUILD_ICD=OFF" "-DGLSLANG_INSTALL_DIR=${glslang}" ];
> +  libraryPath = lib.strings.makeLibraryPath [ vulkan-loader ];
> +
> +  dontPatchELF = true;
> +
> +  cmakeFlags = [
> +    "-DBUILD_ICD=OFF"

I know this existed before your patch, but still, could you add a comment explaining this please?
