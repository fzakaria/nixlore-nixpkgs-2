From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: silence error on non-x86_64 with clang
Date: Sat, 09 Sep 2023 22:24:56 +0000
Message-ID: <251447.rc1320660699@nixpkgs.nixlore.dev>
In-Reply-To: <251447.rc1320544034@nixpkgs.nixlore.dev>
References: <251447@nixpkgs.nixlore.dev> <251447.rc1320544034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251447#discussion_r1320660699
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.4.2.nix b/pkgs/development/compilers/ghc/9.4.2.nix
> @@ -288,6 +288,10 @@ stdenv.mkDerivation (rec {
>        'MinBootGhcVersion="8.10"'
>    '';
>  
> +  # Silence unused function warning due to `popcount16` being defined on all platforms but used only
> +  # on x86_64. This results in an error due to `-Werror`.
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.cc.isClang && !targetPlatform.isx86_64) "-Wno-unused-function";

> Ah, I see, so you're saying that there is a difference between the clang version used for compiling GHC, and the version passed as the LLVM backend?

That appears to be the case.

> Ah, I see. I wonder what changed for you?

The only thing that’s changed system-wise is I’m now running the macOS 14 beta, but I don’t know why that would matter.

> So I guess this PR might end up not being needed?

Possibly not. I can close it for now and reopen if it causes issues on Hydra. It’s very peculiar. In July, I had all the errors causing problems. When I circled back to test again in August, only GHC 9.4.x was failing (and even it’s building now). That was prior to my installing the macOS 14 beta. I was still on 13.5 at that time.
