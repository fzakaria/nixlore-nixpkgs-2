From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Mesa cache fix
Date: Mon, 27 Jul 2020 10:43:49 +0000
Message-ID: <93946.rc460803351@nixpkgs.nixlore.dev>
In-Reply-To: <93946.patch.48d248e34526@nixpkgs.nixlore.dev>
References: <93946@nixpkgs.nixlore.dev> <93946.patch.48d248e34526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93946#discussion_r460803351
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/llvm.nix b/pkgs/development/compilers/llvm/10/llvm.nix
> @@ -100,6 +100,9 @@ in stdenv.mkDerivation (rec {
>      ln -sv $PWD/lib $out
>    '';
>  
> +  # mesa drivers use the build-id as a cache key
> +  LDFLAGS = optionalString enableSharedLibraries "-Wl,--build-id=sha1";

I don't understand why this change is required for LLVM (might be due to my lack of understanding). Shouldn't only the build-id of the RADV driver matter?

According to https://gitlab.freedesktop.org/mesa/mesa/-/commit/6a884014e46ab0ccca5c900f692898ffb02469e6 some drivers use the combination of both build IDs (I haven't checked if that's still the case) but even then shouldn't it be enough that Mesa's build-id changes (or will the lack of a LLVM build ID cause issues)?
