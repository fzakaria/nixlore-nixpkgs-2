From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix GHC not building with musl
Date: Tue, 20 Jul 2021 00:17:27 +0000
Message-ID: <129289.rc672717668@nixpkgs.nixlore.dev>
In-Reply-To: <129289.rc663967264@nixpkgs.nixlore.dev>
References: <129289@nixpkgs.nixlore.dev> <129289.rc663967264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129289#discussion_r672717668
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.4.nix b/pkgs/development/compilers/ghc/8.10.4.nix
> @@ -38,13 +38,31 @@
> [...]
>      (if useLLVM then "perf-cross" else "perf-cross-ncg")
>  
> +, #  Whether to build sphinx documentation.
> +  enableDocs ? (
> +    # Docs disabled for musl and cross because it's a large task to keep
> +    # all `sphinx` dependencies building in those environments.
> +    # `sphinx` pullls in among others:
> +    # Ruby, Python, Perl, Rust, OpenGL, Xorg, gtk, LLVM.

Resolved on Matrix: https://matrix.to/#/!RbXGJhHMsnQcNIDFWN:nixos.org/$2dtglPPokoMcxS7yQt53iBLFvMkqr-R3yqdYA5hJyVg?via=nixos.org&via=matrix.org&via=orbstheorem.ch

> oh yeah it [`pkgsMusl`] isn't cross compiled, nevermind
>
> https://github.com/NixOS/nixpkgs/blob/6cc55fd6380dd892f1d41ba7d07efa2a813d38fe/pkgs/top-level/stage.nix#L178-L193
