From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc 8.x: fix cross compilation to windows
Date: Tue, 03 Aug 2021 09:26:51 +0000
Message-ID: <132199.rc681592819@nixpkgs.nixlore.dev>
In-Reply-To: <132199.rc680348980@nixpkgs.nixlore.dev>
References: <132199@nixpkgs.nixlore.dev> <132199.rc680348980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132199#discussion_r681592819
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.4.nix b/pkgs/development/compilers/ghc/8.10.4.nix
> @@ -122,7 +124,7 @@ let
>    # Use gold either following the default, or to avoid the BFD linker due to some bugs / perf issues.
>    # But we cannot avoid BFD when using musl libc due to https://sourceware.org/bugzilla/show_bug.cgi?id=23856
>    # see #84670 and #49071 for more background.
> -  useLdGold = targetPlatform.linker == "gold" || (targetPlatform.linker == "bfd" && !targetPlatform.isMusl);
> +  useLdGold = targetPlatform.linker == "gold" || (targetPlatform.linker == "bfd" && !targetPlatform.isMusl && !targetPlatform.isWindows);

gold is ELF only so this is likely the issue. I think we maybe should make this fact discoverable via a passthru attribute or something in the binutils derivation? I think executable format is part of the platform set already, so shouldn't be too hard.
