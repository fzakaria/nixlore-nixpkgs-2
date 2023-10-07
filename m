From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Sat, 07 Oct 2023 17:14:42 +0000
Message-ID: <212119.rc1349547544@nixpkgs.nixlore.dev>
In-Reply-To: <212119.rc1349496706@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev> <212119.rc1349496706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1349547544
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecc/package.nix b/pkgs/by-name/ec/ecc/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +      owner = "eunomia-bpf";
> +      repo = "bpftool";
> +      rev = "05940344f5db18d0cb1bc1c42e628f132bc93123";
> +      hash = "sha256-g2gjixfuGwVnFlqCMGLWVPbtKOSpQI+vZwIZciXFPTc=";
> +      fetchSubmodules = true;
> +    };
> +
> +    buildInputs = [ llvmPackages_16.clang llvmPackages_16.libllvm.dev elfutils zlib ];

> @oluceps sorry for all of those iterations, but I was wondering now. Why is `clang` here? Could it be it belongs to `nativeBuildInputs`? And why do you explicitly specify version 16 here? I'm guessing you wanted the same llvm as used by rust? I have tested the changes I just pushed to this PR, and it seems fine. Tell me what do you think, and if you like it. Please squash my commits.

The default llvm version in nixpkgs is also works, but I think keeping it identical with rust's llvm version is indeed better. `clang` in here is to enable clang `CO-RE` feature for `bpftool`. Thanks for your helpful insights!
