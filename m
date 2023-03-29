From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Wed, 29 Mar 2023 19:59:42 +0000
Message-ID: <222273.rc1152421777@nixpkgs.nixlore.dev>
In-Reply-To: <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1152421777
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,241 @@
> [...]
> +  llvm = (llvmPackages.llvm.override {
> +    llvmTargetsToBuild = [ "NATIVE" "NVPTX" ];
> +    # Upstream CI sets these too:
> +    # targetProjects = [ "mlir" ];
> +    extraCMakeFlags = [
> +      "-DLLVM_INSTALL_UTILS=ON"
> +    ];
> +  });

Don't override at the package level, instead expose e.g. at `llvmPackages_rocm.llvmWithCuda`  and consume as an argument so that users can substitute it? Not sure if it's worth the effort
