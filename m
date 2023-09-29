From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timidity: fix build with clang 16
Date: Fri, 29 Sep 2023 15:46:20 +0000
Message-ID: <253725.rc1341533913@nixpkgs.nixlore.dev>
In-Reply-To: <253725.patch.6943a9a6febe@nixpkgs.nixlore.dev>
References: <253725@nixpkgs.nixlore.dev> <253725.patch.6943a9a6febe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253725#discussion_r1341533913
X-GitHub-Login: toonn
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

Why aren't these lines just included in the rest of the here-document?
