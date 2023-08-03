From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 03 Aug 2023 09:39:12 +0000
Message-ID: <246577.rc1282929040@nixpkgs.nixlore.dev>
In-Reply-To: <246577.rc1282547201@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev> <246577.rc1282547201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#discussion_r1282929040
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/default.nix b/pkgs/development/compilers/llvm/16/default.nix
> @@ -306,6 +322,13 @@ in let
>        bintools = bintools';
>        extraPackages = [ ];
>        extraBuildCommands = mkExtraBuildCommands0 cc;
> +      nixSupport.cc-cflags = [

I found a possibly better solution, which is to pass `-nostdlib` only to libcxxabi (which it turns out the darwin bootstrap also used early on, so I removed it from there). This prevents clang from trying to link the startfiles and libgcc.
