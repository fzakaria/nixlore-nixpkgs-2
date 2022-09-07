From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: build builtins on darwin
Date: Wed, 07 Sep 2022 17:19:18 +0000
Message-ID: <186575.rc965100670@nixpkgs.nixlore.dev>
In-Reply-To: <186575.rc963654944@nixpkgs.nixlore.dev>
References: <186575@nixpkgs.nixlore.dev> <186575.rc963654944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186575#discussion_r965100670
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
> @@ -15,7 +15,8 @@ stdenv.mkDerivation {
>    inherit version;
>    src = fetch "compiler-rt" "0x1j8ngf1zj63wlnns9vlibafq48qcm72p4jpaxkmkb4qw0grwfy";
>  
> -  nativeBuildInputs = [ cmake python3 libllvm.dev ];
> +  nativeBuildInputs = [ cmake python3 libllvm.dev ]
> +     ++ lib.optional stdenv.isDarwin xcbuild.xcrun;

I guess it's related in the sense that xcbuild, xcrun, xcode-select, etc all emulate Xcode tooling. It's probably called xcbuild because the core tool its packaging is [facebook/xcbuild](https://github.com/facebookarchive/xcbuild)? And the rest of it is small Nix shims.

But facebook/xcbuild is also unmaintained. It looks like we have several dozen packages using it, though not sure how many use the xcbuild parts, and how many just need the Nix shims. Also not sure how well it is capable of building newer Xcode projects (including Swift stuff).

It might make sense to move the non-xcbuild stuff to a separate top-level attribute, like `xcode-shims`? Maybe @matthewbauer has a stronger opinion. 🙂
