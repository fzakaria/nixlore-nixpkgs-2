From: "sableseyler" <sableseyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 1.0.0pre1175_ef6a75f -> 1.0.0-beta3
Date: Sat, 22 May 2021 01:19:45 +0000
Message-ID: <122665.rc637334293@nixpkgs.nixlore.dev>
In-Reply-To: <122665.patch.158f59917fea@nixpkgs.nixlore.dev>
References: <122665@nixpkgs.nixlore.dev> <122665.patch.158f59917fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122665#discussion_r637334293
X-GitHub-Login: sableseyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -1,61 +1,70 @@
> [...]
>  
> -  nativeBuildInputs = [ lua ];
> -  buildInputs = with llvmPackages; [ llvm clang-unwrapped ncurses ];
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [
> +    (symlinkJoin {
> +      name = "llvmClangMerged";
> +      paths = with llvmPackages; [ llvm clang-unwrapped ];

This is going to need to be tweaked in response to https://github.com/NixOS/nixpkgs/commit/7869d1654517c028aa76fc1dedc9b5ac301a867a, and the splitting of every LLVM package into multiple outputs. It looks like including `.out`, `.lib`, and `.dev` for each should be sufficient.
