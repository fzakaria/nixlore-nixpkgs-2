From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Fri, 30 Apr 2021 05:34:58 +0000
Message-ID: <111487.rc623622409@nixpkgs.nixlore.dev>
In-Reply-To: <111487.rc622597323@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.rc622597323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r623622409
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/clang/default.nix b/pkgs/development/compilers/llvm/11/clang/default.nix
> @@ -19,26 +20,31 @@ let
> [...]
>  
> -    nativeBuildInputs = [ cmake python3 lld ]
> +    nativeBuildInputs = [ cmake python3 ]
>        ++ lib.optional enableManpages python3.pkgs.sphinx
>        ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
>  
> -    buildInputs = [ libxml2 llvm ];
> +    buildInputs = [ libxml2 llvm.dev lld ];

there is `lib.getDev` mapped on these by default, so `lld is fine. Just need `llvm.dev` to work around the explicit output as described above.

Also `lld` is removed because I don't think it's needed, and `llvm` is no` libllvm` obviating the issue.
