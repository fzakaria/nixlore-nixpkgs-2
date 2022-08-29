From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aptos: init at unstable-2022-08-26
Date: Mon, 29 Aug 2022 19:40:11 +0000
Message-ID: <188850.rc957728197@nixpkgs.nixlore.dev>
In-Reply-To: <188850.patch.85200fa38b22@nixpkgs.nixlore.dev>
References: <188850@nixpkgs.nixlore.dev> <188850.patch.85200fa38b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188850#discussion_r957728197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/aptos/default.nix b/pkgs/applications/blockchains/aptos/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +        # ensure we are using LLVM to compile
> +        LLVM_CONFIG_PATH = "${llvm}/bin/llvm-config";
> +
> +        # see https://github.com/NixOS/nixpkgs/issues/52447#issuecomment-852079285
> +        LIBCLANG_PATH = "${libclang.lib}/lib";
> +        BINDGEN_EXTRA_CLANG_ARGS =
> +          "-isystem ${libclang.lib}/lib/clang/${lib.getVersion clang}/include";

```suggestion
        LIBCLANG_PATH = "${llvmPackages_12.libclang.lib}/lib";
        BINDGEN_EXTRA_CLANG_ARGS = with llvmPackages_12; "-isystem ${libclang.lib}/lib/clang/${lib.getVersion clang}/include";
```
