From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: silence error on non-x86_64 with clang
Date: Sat, 09 Sep 2023 15:17:27 +0000
Message-ID: <251447.rc1320589101@nixpkgs.nixlore.dev>
In-Reply-To: <251447.rc1320544034@nixpkgs.nixlore.dev>
References: <251447@nixpkgs.nixlore.dev> <251447.rc1320544034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251447#discussion_r1320589101
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.4.2.nix b/pkgs/development/compilers/ghc/9.4.2.nix
> @@ -288,6 +288,10 @@ stdenv.mkDerivation (rec {
>        'MinBootGhcVersion="8.10"'
>    '';
>  
> +  # Silence unused function warning due to `popcount16` being defined on all platforms but used only
> +  # on x86_64. This results in an error due to `-Werror`.
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.cc.isClang && !targetPlatform.isx86_64) "-Wno-unused-function";

`-Wno-unused-function` is supported by at least clang 3. Otherwise, it’d need to be added conditionally based on the clang version (e.g., #253740). Applying this patch without #241692 shouldn’t negatively affect anything. 

> My understanding is that GHC has a single version (or a range of versions) of LLVM that it supports. Would a better fix here be hard-coding the LLVM version used in pkgs/top-level/haskell-packages.nix? We already do this for a few of our compilers, if I recall correctly.

GHC 9.4.x does specify an LLVM version, but isn’t that for the LLVM backend? When I look at the result of the `preConfigure` script, it’s setting `CC`, etc to clang 16.

---

However, when I drop this patch from my clang 16 branch (to get the specific error and check the build process), it builds successfully. The log shows numerous “errors” related to strict prototypes and this unused function, but they’re being treated as warnings. 🤨

I have no idea what changed or why it started working.
