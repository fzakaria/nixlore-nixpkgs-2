From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] WIP: Cross compilation to musl32 support
Date: Fri, 05 Jun 2020 20:35:28 +0000
Message-ID: <89471.rc436152057@nixpkgs.nixlore.dev>
In-Reply-To: <89471.patch.80a81a614ca0@nixpkgs.nixlore.dev>
References: <89471@nixpkgs.nixlore.dev> <89471.patch.80a81a614ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89471#discussion_r436152057
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/7/default.nix b/pkgs/development/compilers/gcc/7/default.nix
> @@ -65,6 +65,10 @@ let majorVersion = "7";
>        })
>        ++ optional langFortran ../gfortran-driving.patch
>        ++ optional (targetPlatform.libc == "musl" && targetPlatform.isPower) ../ppc-musl.patch
> +      ++ optional (targetPlatform.libc == "musl" && targetPlatform.isx86_32) (fetchpatch {

is this still an issue with gcc 8+?
