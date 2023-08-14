From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.26.10 -> 6.28.06
Date: Mon, 14 Aug 2023 16:49:58 +0000
Message-ID: <215187.rc1293726988@nixpkgs.nixlore.dev>
In-Reply-To: <215187.rc1293610611@nixpkgs.nixlore.dev>
References: <215187@nixpkgs.nixlore.dev> <215187.rc1293610611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215187#discussion_r1293726988
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -55,31 +58,21 @@
> [...]
> -
> -in
> -
>  stdenv.mkDerivation rec {
> +VERBOSE=1;
> +failureHook = ''
> +  find . -name rootcling_stage1 -exec ldd {} \;
> +'';

That was for debugging the issue with builtin_llvm=OFF. I will be reverting this later.
