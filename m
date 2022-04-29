From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gcc: if isPower64, add --with-long-double-64 --without-long-double-128
Date: Fri, 29 Apr 2022 08:36:44 +0000
Message-ID: <170857.rc861578932@nixpkgs.nixlore.dev>
In-Reply-To: <170857.rc861498104@nixpkgs.nixlore.dev>
References: <170857@nixpkgs.nixlore.dev> <170857.rc861498104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170857#discussion_r861578932
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/10/default.nix b/pkgs/development/compilers/gcc/10/default.nix
> @@ -67,6 +67,7 @@ let majorVersion = "10";
>        ++ optional langAda ../gnat-cflags.patch
>        ++ optional langFortran ../gfortran-driving.patch
>        ++ optional (targetPlatform.libc == "musl" && targetPlatform.isPower) ../ppc-musl.patch
> +      ++ optional (targetPlatform.isMusl         && targetPlatform.isPower64) ./backport-libgcc-fix-PR97653.patch

I'll try that as soon as my current rebuild-the-world finishes.

However even in that case could we still keep the line above?  At least that way if somebody needs gcc10 for some reason it will work.

PS, that line is actually from #170400, which this PR builds on top of.  That PR is ready for review and possible merge; this one is still WIP but getting very close.
