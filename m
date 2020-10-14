From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update Vulkan, SPIR-V, glslang and shaderc
Date: Wed, 14 Oct 2020 19:27:24 +0000
Message-ID: <94049.rc504919454@nixpkgs.nixlore.dev>
In-Reply-To: <94049.patch.00946dc283ad@nixpkgs.nixlore.dev>
References: <94049@nixpkgs.nixlore.dev> <94049.patch.00946dc283ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94049#discussion_r504919454
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/glslang/default.nix b/pkgs/development/compilers/glslang/default.nix
> @@ -20,22 +49,22 @@ stdenv.mkDerivation rec {
>  
>    # These get set at all-packages, keep onto them for child drvs
>    passthru = {
> -    inherit spirv-tools spirv-headers;
> +    inherit localSpirv-tools localSpirv-headers;

Small nitpick - this is a change in the "API" of it - use `spirv-tools = localSpirv-tools`, etc.
