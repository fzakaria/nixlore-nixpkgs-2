From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_13: init at 13.0.0-rc1
Date: Wed, 04 Aug 2021 12:03:36 +0000
Message-ID: <132643.rc682551180@nixpkgs.nixlore.dev>
In-Reply-To: <132643.patch.f3f86d47220e@nixpkgs.nixlore.dev>
References: <132643@nixpkgs.nixlore.dev> <132643.patch.f3f86d47220e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132643#discussion_r682551180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/llvm/default.nix b/pkgs/development/compilers/llvm/13/llvm/default.nix
> @@ -0,0 +1,217 @@
> [...]
> +          "-DCMAKE_RANLIB=${nativeBintools}/bin/${nativeBintools.targetPrefix}ranlib"
> +        ];
> +      in "-DCROSS_TOOLCHAIN_FLAGS_NATIVE:list=${lib.concatStringsSep ";" nativeToolchainFlags}"
> +    )
> +  ];
> +
> +  postBuild = ''
> +    rm -fR $out

```suggestion
    rm -r $out
```
otherwise we ignore errors.
