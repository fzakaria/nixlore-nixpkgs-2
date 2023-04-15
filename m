From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: only disable aligned_alloc for darwin build/host/target platforms
Date: Sat, 15 Apr 2023 14:50:35 +0000
Message-ID: <226290.rc1167562241@nixpkgs.nixlore.dev>
In-Reply-To: <226290.patch.b9aabd8c008e@nixpkgs.nixlore.dev>
References: <226290@nixpkgs.nixlore.dev> <226290.patch.b9aabd8c008e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226290#discussion_r1167562241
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

I think it's a bit more tricky: `aligned_alloc` is `gcc`'s builtin. As a result I expect it to be used both in `gcc`'s binary and target libraries built by `gcc`. That means you likely want `ac_cv_func_aligned_alloc=no` for `--host=darwin` (and any `--target=`) to keep the properties of `gcc` binary. And for `--target=darwin` to keep the properties of target libraries like `libgomp`.

In theory it would be nice if `gcc`'s build system provided hooks to affect only host or only target with `ac_cv_func_aligned_alloc=no`. But it's a bit tricky to get right. I think the canonical way to do it is to pass it via `STAGE{2,3}_CONFIGURE_FLAGS` to `gcc`.

Getting back to your issue you might get a reasonable outcome with `lib.optionalString (hostPlatform.isDarwin || targetPlatform.isDarwin)`.
