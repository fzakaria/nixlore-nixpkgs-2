From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Tue, 24 Jan 2023 15:30:35 +0000
Message-ID: <209536.rc1085495340@nixpkgs.nixlore.dev>
In-Reply-To: <209536.rc1085484163@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev> <209536.rc1085484163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#discussion_r1085495340
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15036,6 +15044,15 @@ with pkgs;
> [...]
> +    buildLlvmTools = buildPackages.llvmPackages_15.tools;
> +    targetLlvmLibraries = targetPackages.llvmPackages_15.libraries or llvmPackages_15.libraries;
> +    # Clang 12 is required because it support __attribute__((using_if_exists))
> +    # https://github.com/llvm/llvm-project/blob/llvmorg-14.0.6/libcxx/include/__config#L423-L424
> +    stdenv = if stdenv.isDarwin then llvmPackages_13.stdenv else stdenv;
> +  }));
> +
>    llvmPackages_latest = llvmPackages_14;

Not now. We should do it in staging so that we don't break other packages instantly.
