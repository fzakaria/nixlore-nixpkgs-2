From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Mon, 12 Feb 2024 11:18:57 +0000
Message-ID: <244062.rc1486044612@nixpkgs.nixlore.dev>
In-Reply-To: <244062.rc1484369358@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev> <244062.rc1484369358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1486044612
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambu-unwrapped/package.nix b/pkgs/by-name/ba/bambu-unwrapped/package.nix
> @@ -0,0 +1,242 @@
> [...]
> +, verilator
> +, gmpxx
> +, buddy
> +, bash
> +  # 32bit Clang with a supported major version
> +, clangFrontends ? [ pkgsi686Linux.llvmPackages_16 ]
> +  # 32bit GCC with a supported major version
> +, gccFrontends ? [ pkgsi686Linux.gcc8 pkgsi686Linux.gcc6 pkgsi686Linux.gcc7 ]

The advantage of having multiple LLVM versions is that bambu can read LLVM IR in the textual format even if it is an older LLVM IR version. However the build currently breaks with older LLVM versions. At the start of the 2024 the build still worked with LLVM 8, 10, 11, 12 and 13 but since the last rebase on master it seems broken. As the version of bambu did not change, I suspect that something was changed in the LLVM build in nix. I was not yet able to investigate that further, but the LLVM 16 should probably suffice.

The older GCC versions can be useful, as they have different bugs and the available optimizations vary slightly. I will remove them from the defaults, as I have never needed them.
