From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aptos: init at unstable-2022-08-26
Date: Mon, 29 Aug 2022 19:39:47 +0000
Message-ID: <188850.rc957727913@nixpkgs.nixlore.dev>
In-Reply-To: <188850.patch.85200fa38b22@nixpkgs.nixlore.dev>
References: <188850@nixpkgs.nixlore.dev> <188850.patch.85200fa38b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188850#discussion_r957727913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/aptos/default.nix b/pkgs/applications/blockchains/aptos/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +        # Needed to get openssl-sys to use pkg-config.
> +        OPENSSL_NO_VENDOR = 1;
> +        OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
> +        OPENSSL_DIR = "${lib.getDev openssl}";
> +
> +        # ensure we are using LLVM to compile
> +        LLVM_CONFIG_PATH = "${llvm}/bin/llvm-config";

```suggestion
        LLVM_CONFIG_PATH = "${llvmPackages_12.llvm}/bin/llvm-config";
```
