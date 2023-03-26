From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Sun, 26 Mar 2023 23:22:20 +0000
Message-ID: <222273.rc1148669688@nixpkgs.nixlore.dev>
In-Reply-To: <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1148669688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,234 @@
> [...]
> +    (llvmPackages.llvm.override {
> +      llvmTargetsToBuild = [ "NATIVE" "NVPTX" ];
> +      # Upstream CI sets these too:
> +      # targetProjects = [ "mlir" ];
> +      extraCMakeFlags = [
> +        "-DLLVM_INSTALL_UTILS=ON"
> +      ];
> +    })

This should be done on a higher level, maybe a let in, to prevent accessing the unpatched llvm by accident
