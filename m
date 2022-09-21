From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14.{mlir,flang}: init
Date: Wed, 21 Sep 2022 09:33:52 +0000
Message-ID: <163878.rc976285575@nixpkgs.nixlore.dev>
In-Reply-To: <163878.rc975732223@nixpkgs.nixlore.dev>
References: <163878@nixpkgs.nixlore.dev> <163878.rc975732223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163878#discussion_r976285575
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/14/mlir/default.nix b/pkgs/development/compilers/llvm/14/mlir/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  ] ++ lib.optionals enableRunners ([
> +    "-DMLIR_ENABLE_SPIRV_CPU_RUNNER=ON"
> +  ] ++ lib.optional enableVulkan "-DMLIR_ENABLE_VULKAN_RUNNER=ON");
> +
> +  # Patch around check for being built native (maybe because not built w/LLVM?)
> +  postPatch = lib.optionalString enableRunners ''
> +    for x in **/CMakeLists.txt; do
> +      substituteInPlace "$x" --replace 'if(TARGET ''${LLVM_NATIVE_ARCH})' 'if (1)'

globstar doesn't seem to be enabled in stdenv/bash, so the for loop doesn't process files recursively. We can use `find -name CMakeLists.txt | while read f; do ...; done` instead.
