From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Thu, 21 Jul 2022 00:14:01 +0000
Message-ID: <181943.rc926147369@nixpkgs.nixlore.dev>
In-Reply-To: <181943.patch.34636efceda7@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev> <181943.patch.34636efceda7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#discussion_r926147369
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -111,9 +111,30 @@ let
> [...]
> +      # cases. As a result libc headers don't get found for cross case
> +      # and many modern features get disabled (libssp is used instead of
> +      # target-specific implementations and similar). More details at:
> +      #   https://github.com/NixOS/nixpkgs/pull/181802#issuecomment-1186822355
> +      #
> +      # We pick "/" path to effectively avoid sysroot offset and make it work
> +      # as a native case.
> +      "--with-build-sysroot=/"

```suggestion
    ] ++ lib.optionals (buildPlatform != hostPlatform) [
      "--with-build-sysroot=/"
```

Your original PR 4e7037168475458af2a4e30012f579adcda60ca9 had `lib.optionals (buildPlatform != hostPlatform ...`, but that conditional seems to be missing from dd1215865e1fccdedf099dd20cb0610a5c9cc8be.  Was that intentional?
