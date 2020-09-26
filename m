From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: update 0.38.1
Date: Sat, 26 Sep 2020 23:14:49 +0000
Message-ID: <98598.rc495504842@nixpkgs.nixlore.dev>
In-Reply-To: <98598.patch.4646ca81d285@nixpkgs.nixlore.dev>
References: <98598@nixpkgs.nixlore.dev> <98598.patch.4646ca81d285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98598#discussion_r495504842
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -1,85 +1,114 @@
> [...]
> -    # Fix tests
> -    substituteInPlace packages/process/_test.pony \
> -        --replace '"/bin/' '"${coreutils}/bin/'
> -    substituteInPlace packages/process/_test.pony \
> -        --replace '=/bin' "${coreutils}/bin"
> +  postUnpack = ''
> +    mkdir -p source/build/build_libs/gbenchmark-prefix/src
> +    tar -C source/build/build_libs/gbenchmark-prefix/src -zxvf '${ponygbenchmark}'

```suggestion
    tar -C source/build/build_libs/gbenchmark-prefix/src -zxvf "$ponygbenchmark"
```
Should me more override-friendly this way.
