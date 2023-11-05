From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Sun, 05 Nov 2023 00:02:26 +0000
Message-ID: <233628.rc1382483817@nixpkgs.nixlore.dev>
In-Reply-To: <233628.rc1382474004@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev> <233628.rc1382474004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#discussion_r1382483817
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
> @@ -5,89 +5,6 @@
> [...]
> -  # https://doc.rust-lang.org/reference/conditional-compilation.html#target_os
> -  toTargetOs = platform:
> -    /**/ if platform ? rustc.platform then platform.rustc.platform.os or "none"
> -    else if platform.isDarwin then "macos"
> -    else platform.parsed.kernel.name;
> -
> -  # https://doc.rust-lang.org/reference/conditional-compilation.html#target_family
> -  toTargetFamily = platform:

Also, I'm totally in favor of the refactoring in d51b7f8893470d998a344acfc2eefdbdf413b2cd, but it seems a little bit weird to hide it in a PR whose title is mostly about cross-compiling a C/C++ codebase (mesa).  Could you just expose whatever extra bits you need exposed for meson, and then do the cleanup in a separate PR?  I don't want waiting for `crate2nix` to switch to the new API to block `mesa` from working...
