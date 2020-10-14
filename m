From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update Vulkan, SPIR-V, glslang and shaderc
Date: Wed, 14 Oct 2020 19:29:35 +0000
Message-ID: <94049.rc504920841@nixpkgs.nixlore.dev>
In-Reply-To: <94049.patch.00946dc283ad@nixpkgs.nixlore.dev>
References: <94049@nixpkgs.nixlore.dev> <94049.patch.00946dc283ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94049#discussion_r504920841
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vulkan-validation-layers/default.nix b/pkgs/development/tools/vulkan-validation-layers/default.nix
> @@ -20,8 +67,8 @@ stdenv.mkDerivation rec {
>    ];
>  
>    buildInputs = [
> -    glslang
> -    spirv-headers
> +    localGlslang
> +    localGlslang.localSpirv-headers

If you change back the API, as I think you should, don't forget this place. Note it shouldn't trigger rebuilds, but please check it all.
