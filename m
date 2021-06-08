From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: check for targetPlatform.linker to determine if gold is available
Date: Tue, 08 Jun 2021 19:38:45 +0000
Message-ID: <126205.rc647740752@nixpkgs.nixlore.dev>
In-Reply-To: <126205.rc647631042@nixpkgs.nixlore.dev>
References: <126205@nixpkgs.nixlore.dev> <126205.rc647631042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126205#discussion_r647740752
X-GitHub-Login: sternenseemann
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

> One other question I had: what made you want to change/fix this? Were you seeing a problem that targetPlatform.useLLVM wasn't catching?

`useLLVM` implies `linker == "lld"`, but we recently made it (theoretically) possible to have something like `useLLVM` without `linker == "lld"` (which was when `linker` was introduced in the first place). Thus checking `linker` is more accurate and future proof.

`bfd` implies the `binutils` package is used for `bintools` which contains `ld.gold` at least in nixpkgs.
