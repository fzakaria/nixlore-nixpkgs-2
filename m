From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: check for targetPlatform.linker to determine if gold is available
Date: Tue, 08 Jun 2021 17:19:39 +0000
Message-ID: <126205.rc647643017@nixpkgs.nixlore.dev>
In-Reply-To: <126205.rc647631042@nixpkgs.nixlore.dev>
References: <126205@nixpkgs.nixlore.dev> <126205.rc647631042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126205#discussion_r647643017
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.4.nix b/pkgs/development/compilers/ghc/8.10.4.nix
> @@ -91,7 +91,7 @@ let
>  
>    # ld.gold is disabled for musl libc due to https://sourceware.org/bugzilla/show_bug.cgi?id=23856
>    # see #84670 and #49071 for more background.
> -  useLdGold = targetPlatform.isLinux && !(targetPlatform.useLLVM or false) && !targetPlatform.isMusl;
> +  useLdGold = targetPlatform.isLinux && targetPlatform.linker == "bfd" && !targetPlatform.isMusl;

`ld.bfd` is the classic GNU ld that uses the bfd library which was (at least historically) behind most of binutils and gdb. `ld.gold` is the alternative one that is a bit odd that it is even part of the binutils project at all. Had it been started a few years later, I assume it would have been an LLVM instead (and been more like LLD).
