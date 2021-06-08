From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: check for targetPlatform.linker to determine if gold is available
Date: Tue, 08 Jun 2021 17:01:58 +0000
Message-ID: <126205.rc647631042@nixpkgs.nixlore.dev>
In-Reply-To: <126205.patch.036eef1d1e5d@nixpkgs.nixlore.dev>
References: <126205@nixpkgs.nixlore.dev> <126205.patch.036eef1d1e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126205#discussion_r647631042
X-GitHub-Login: cdepillabout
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

What does `targetPlatform.linker == "bfd"` mean?

(Also, why does this mean that gold should be used?)

-------------------------------

One other question I had: what made you want to change/fix this?  Were you seeing a problem that `targetPlatform.useLLVM` wasn't catching?

Ideally I guess there would be a comment here explaining the reasoning for the check.  At the very least, I don't know what is going on here (although I did sort of understand the `!useLLVM` check).
