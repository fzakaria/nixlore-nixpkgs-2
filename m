From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: fix c++ headers when same triplet cross compiling
Date: Wed, 28 Jun 2023 23:32:28 +0000
Message-ID: <240435.rc1245919747@nixpkgs.nixlore.dev>
In-Reply-To: <240435.rc1245917008@nixpkgs.nixlore.dev>
References: <240435@nixpkgs.nixlore.dev> <240435.rc1245917008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240435#discussion_r1245919747
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -135,6 +135,8 @@ let
>        # We pick "/" path to effectively avoid sysroot offset and make it work
>        # as a native case.
>        "--with-build-sysroot=/"
> +      # Same with the stdlibc++ headers embedded in the gcc output
> +      "--with-gxx-include-dir=${placeholder "out"}/include/c++/12.3.0/"

Thank you! Done: https://github.com/NixOS/nixpkgs/pull/240435/commits/51ea2f3508c704807b37d4785760e84f8721e567#diff-087aaf4dd2e95c4608bf01908e7c84f9a4b3af4a7b763ea4f0103fd696812641R139.
