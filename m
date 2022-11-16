From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: divided into lts package and stable
Date: Wed, 16 Nov 2022 13:58:43 +0000
Message-ID: <201487.rc1024033845@nixpkgs.nixlore.dev>
In-Reply-To: <201487.rc1024008845@nixpkgs.nixlore.dev>
References: <201487@nixpkgs.nixlore.dev> <201487.rc1024008845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201487#discussion_r1024033845
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23520,12 +23520,12 @@ with pkgs;
> [...]
> -    # upstream requires llvm12 as of v22.3.2.2
> +  inherit (callPackage ../servers/clickhouse {
> +    # upstream requires llvm13 as of v22.8.5.29
>      inherit (llvmPackages_13) clang-unwrapped lld llvm;
>      llvm-bintools = llvmPackages_13.bintools;
>      stdenv = llvmPackages_13.stdenv;
> -  };
> +  }) clickhouse clickhouse-lts;

I took this example from: https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/hbase/default.nix
