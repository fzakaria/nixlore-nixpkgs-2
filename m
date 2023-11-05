From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Sun, 05 Nov 2023 07:13:54 +0000
Message-ID: <233628.rc1382520190@nixpkgs.nixlore.dev>
In-Reply-To: <233628.rc1382474004@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev> <233628.rc1382474004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#discussion_r1382520190
X-GitHub-Login: alyssais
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

The refactoring is necessary so that we can access this data in make-derivation.nix, which is necessary to fix Mesa cross compilation.  I've been working on fixing this problem with Mesa for a year and a half.  I don't think another few days while last-minute bugs are going to make a difference.  I definitely don't want to have duplicate code, because it might start diverging, and what if something comes up and I don't have the capacity to clean it up straight away?  It's much better to get it fixed atomically.
