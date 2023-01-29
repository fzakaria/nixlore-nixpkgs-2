From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sun, 29 Jan 2023 13:53:28 +0000
Message-ID: <186484.rc1089968205@nixpkgs.nixlore.dev>
In-Reply-To: <186484.r1274201297@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.r1274201297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r1089968205
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/12/serenity-libtool-enable-shared-library-support.patch b/pkgs/development/compilers/gcc/12/serenity-libtool-enable-shared-library-support.patch
> @@ -0,0 +1,168 @@
> [...]
> +@@ -14721,6 +14721,10 @@ sysv4 | sysv4.3*)
> + tpf*)
> +   lt_cv_deplibs_check_method=pass_all
> +   ;;
> ++
> ++serenity*)
> ++  lt_cv_deplibs_check_method=pass_all
> ++  ;;

Even if we need this patch, we shouldn't need this part, because we tell libtool to use `pass_all` on _every_ platform.

https://github.com/NixOS/nixpkgs/blob/cc5d7715bc8e2911de3b90b8e1388d81bd72a92c/pkgs/stdenv/generic/setup.sh#L1193
