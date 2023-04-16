From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: only disable aligned_alloc for darwin build/host/target platforms
Date: Sun, 16 Apr 2023 06:14:12 +0000
Message-ID: <226290.rc1167730728@nixpkgs.nixlore.dev>
In-Reply-To: <226290.rc1167562241@nixpkgs.nixlore.dev>
References: <226290@nixpkgs.nixlore.dev> <226290.rc1167562241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226290#discussion_r1167730728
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

Reading through `gcc/doc/install.texi` I found this bit (TIL!):

```
@subsubheading Overriding @command{configure} test results

Sometimes, it might be necessary to override the result of some
@command{configure} test, for example in order to ease porting to a new
system or work around a bug in a test.  The toplevel @command{configure}
script provides three variables for this:

@table @code

@cindex @code{build_configargs}
@item build_configargs
The contents of this variable is passed to all build @command{configure}
scripts.

@cindex @code{host_configargs}
@item host_configargs
The contents of this variable is passed to all host @command{configure}
scripts.

@cindex @code{target_configargs}
@item target_configargs
The contents of this variable is passed to all target @command{configure}
scripts.

@end table
```

Thus most robust way to get that behavior might be the (untested):

```nix
lib.optionalString (buildPlatform.isDarwin) ''
      export build_configargs=ac_cv_func_aligned_alloc=no
'' ++ lib.optionalString (hostPlatform.isDarwin) ''
      export host_configargs=ac_cv_func_aligned_alloc=no
'' ++ lib.optionalString (targetPlatform.isDarwin) ''
      export target_configargs=ac_cv_func_aligned_alloc=no
''
```
