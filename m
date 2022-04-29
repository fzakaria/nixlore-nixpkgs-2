From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gcc: if isPower64, add --with-long-double-64 --without-long-double-128
Date: Fri, 29 Apr 2022 06:46:50 +0000
Message-ID: <170857.rc861498104@nixpkgs.nixlore.dev>
In-Reply-To: <170857.patch.fde903a3afb8@nixpkgs.nixlore.dev>
References: <170857@nixpkgs.nixlore.dev> <170857.patch.fde903a3afb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170857#discussion_r861498104
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/10/default.nix b/pkgs/development/compilers/gcc/10/default.nix
> @@ -67,6 +67,7 @@ let majorVersion = "10";
>        ++ optional langAda ../gnat-cflags.patch
>        ++ optional langFortran ../gfortran-driving.patch
>        ++ optional (targetPlatform.libc == "musl" && targetPlatform.isPower) ../ppc-musl.patch
> +      ++ optional (targetPlatform.isMusl         && targetPlatform.isPower64) ./backport-libgcc-fix-PR97653.patch

Perhaps it would help to instead default the platform to gcc11? (like x86_64-linux and some others)
