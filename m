From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 05:05:49 +0000
Message-ID: <222273.rc1145683847@nixpkgs.nixlore.dev>
In-Reply-To: <222273.patch.378c0c69832c@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.patch.378c0c69832c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1145683847
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/rocm/llvm.nix b/pkgs/development/compilers/llvm/rocm/llvm.nix
> @@ -24,6 +24,8 @@
>  , targetDir ? "llvm"
>  , targetProjects ? [ ]
>  , targetRuntimes ? [ ]
> +# "NATIVE" resolves into x86 or aarch64 depending on stdenv
> +, llvmTargetsToBuild ? [ "NATIVE" ]

CC @NixOS/rocm-maintainers 

I merely needed a way to add NVPTX target when overriding llvm for triton. I'm happy to change the interface to whatever
