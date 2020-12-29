From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc10: use gcc 9 patch of mcfgthread.patch to fix MinGW build
Date: Tue, 29 Dec 2020 23:34:20 +0000
Message-ID: <107918.rc549887256@nixpkgs.nixlore.dev>
In-Reply-To: <107918.patch.2abc80bbc0a1@nixpkgs.nixlore.dev>
References: <107918@nixpkgs.nixlore.dev> <107918.patch.2abc80bbc0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107918#discussion_r549887256
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/10/default.nix b/pkgs/development/compilers/gcc/10/default.nix
> @@ -62,7 +62,7 @@ let majorVersion = "10";
>        ++ optional langFortran ../gfortran-driving.patch
>        ++ optional (targetPlatform.libc == "musl" && targetPlatform.isPower) ../ppc-musl.patch
>        ++ optional (!crossStageStatic && targetPlatform.isMinGW) (fetchpatch {
> -        url = "https://raw.githubusercontent.com/lhmouse/MINGW-packages/${import ../common/mfcgthreads-patches-repo.nix}/mingw-w64-gcc-git/9000-gcc-${majorVersion}-branch-Added-mcf-thread-model-support-from-mcfgthread.patch";
> +        url = "https://raw.githubusercontent.com/lhmouse/MINGW-packages/${import ../common/mfcgthreads-patches-repo.nix}/mingw-w64-gcc-git/9000-gcc-9-branch-Added-mcf-thread-model-support-from-mcfgthread.patch";

Since there's a sha256 below, we should not import mfcgthreads-patches-repo.nix at all IMO - the outputHash always takes precedence over url in Nix.
