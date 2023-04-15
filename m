From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: only disable aligned_alloc for darwin build/host/target platforms
Date: Sat, 15 Apr 2023 22:22:54 +0000
Message-ID: <226290.rc1167644384@nixpkgs.nixlore.dev>
In-Reply-To: <226290.rc1167562241@nixpkgs.nixlore.dev>
References: <226290@nixpkgs.nixlore.dev> <226290.rc1167562241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226290#discussion_r1167644384
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/pre-configure.nix b/pkgs/development/compilers/gcc/common/pre-configure.nix
> @@ -77,7 +77,14 @@ in lib.optionalString (hostPlatform.isSunOS && hostPlatform.is64bit) ''
> [...]
> +# NOTE 2023/4/15: Unfortunately, making this fix depend on hostPlatform
> +# makes binaries cross-compiled from Darwin to Linux different from binaries
> +# built on Linux, cross-compiled or not. Additionally, newer macOS versions
> +# include aligned_alloc in the standard library headers.
> +# Depend on targetPlatform instead, keeping non-cross gcc compatible with macOS
> +# 10.12. Cross-compiling gcc output the same binaries as Linux gcc but
> +# require macOS 10.15.
> ++ lib.optionalString (targetPlatform.isDarwin) ''

My suggestion was based on the following goals:
- when building on darwin build (either for linux or for darwin target) there should be no references to `aligned_allos)
- when building for target darwin (either on linux or darwin build) there should be no references to `aligned_allos)

Hence the `||`.
