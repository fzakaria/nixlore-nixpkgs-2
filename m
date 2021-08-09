From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 2.0.10 -> 2.0.26
Date: Mon, 09 Aug 2021 12:40:57 +0000
Message-ID: <133217.rc685157165@nixpkgs.nixlore.dev>
In-Reply-To: <133217.patch.691464d1209f@nixpkgs.nixlore.dev>
References: <133217@nixpkgs.nixlore.dev> <133217.patch.691464d1209f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133217#discussion_r685157165
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
> @@ -1,17 +1,17 @@
> [...]
>    pname = "emscripten";
> -  version = "2.0.10";
> +  version = "2.0.26";
>  
>    llvmEnv = symlinkJoin {
>      name = "emscripten-llvm-${version}";
> -    paths = with llvmPackages_11; [ clang-unwrapped lld llvm ];
> +    paths = with llvmPackages; [ clang-unwrapped clang-unwrapped.lib lld llvm ];

why remove the pinned version?
If you would prefer upgrading, how about using `_12`
This could create breakage for when people automatically update the llvmPackages attribute.
IMO better to not rely on something that could change.
