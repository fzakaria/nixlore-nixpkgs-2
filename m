From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timidity: fix build with clang 16
Date: Mon, 02 Oct 2023 01:46:33 +0000
Message-ID: <253725.rc1342230147@nixpkgs.nixlore.dev>
In-Reply-To: <253725.rc1341533913@nixpkgs.nixlore.dev>
References: <253725@nixpkgs.nixlore.dev> <253725.rc1341533913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253725#discussion_r1342230147
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/timidity/configure-compat.patch b/pkgs/tools/misc/timidity/configure-compat.patch
> @@ -0,0 +1,33 @@
> [...]
> +   if test "$cross_compiling" = yes; then
> +   ac_cv_func_fork_works=cross
> + else
> +-  cat >conftest.$ac_ext <<_ACEOF
> ++   cat >conftest.$ac_ext <<_ACEOF
> ++/* confdefs.h.  */
> ++_ACEOF
> ++   cat confdefs.h >>conftest.$ac_ext

I was following the style used in the rest of the script for consistency.
