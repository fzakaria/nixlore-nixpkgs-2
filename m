From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Sat, 09 Sep 2023 17:46:58 +0000
Message-ID: <244062.rc1320616959@nixpkgs.nixlore.dev>
In-Reply-To: <244062@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1320616959
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bambu/default.nix b/pkgs/development/compilers/bambu/default.nix
> @@ -0,0 +1,250 @@
> [...]
> +        make -f Makefile.init
> +
> +        mkdir -p ./build
> +        cd ./build
> +
> +        ../configure --prefix=$out \
> +          --build=x86_64-linux --target=x86_64-linux --host=x86_64-linux \
> +    ${if enableClang7 then ''--with-clang7=${clang-with-llvm-7}/bin/clang '' else ""} \

`--with-clang${lib.versions.major llvmPackages.llvm.version}`
