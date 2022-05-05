From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime: 21.42.21270 -> 22.17.23034
Date: Thu, 05 May 2022 22:27:15 +0000
Message-ID: <171656.rc866358847@nixpkgs.nixlore.dev>
In-Reply-To: <171656.rc866317097@nixpkgs.nixlore.dev>
References: <171656@nixpkgs.nixlore.dev> <171656.rc866317097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171656#discussion_r866358847
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/spirv-llvm-translator/default.nix b/pkgs/development/compilers/spirv-llvm-translator/default.nix
> @@ -4,29 +4,42 @@
> [...]
> +    "-DBUILD_SHARED_LIBS=YES"
> +    "-DLLVM_SPIRV_BUILD_EXTERNAL=YES"
>    ];
>  
> +  prePatch = ''
> +    substituteInPlace ./test/CMakeLists.txt \
> +      --replace 'SPIRV-Tools' 'SPIRV-Tools-shared'
> +  '';

Removed in a follow-up
