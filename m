From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Thu, 07 Dec 2023 01:12:23 +0000
Message-ID: <258614.rc1418179796@nixpkgs.nixlore.dev>
In-Reply-To: <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev> <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#discussion_r1418179796
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/llvm/default.nix b/pkgs/development/compilers/llvm/17/llvm/default.nix
> @@ -0,0 +1,427 @@
> [...]
> +    #
> +    # To get around this we patch `lit` to reintroduce `DYLD_LIBRARY_PATH`, when
> +    # present in the test configuration.
> +    #
> +    # It's not clear to me why this isn't an issue for LLVM developers running
> +    # on macOS (nothing about this _seems_ nix specific)..
> +    ./lit-shell-script-runner-set-dyld-library-path.patch
> +  ] ++ lib.optionals enablePolly [

`./llvm-lit-cfg-add-libs-to-dylib-path.patch` has to be moved out of `enablePolly`.
