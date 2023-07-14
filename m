From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: patch an upstream bug in --strip-debug
Date: Fri, 14 Jul 2023 14:38:15 +0000
Message-ID: <243384.rc1263814161@nixpkgs.nixlore.dev>
In-Reply-To: <243384.rc1263810781@nixpkgs.nixlore.dev>
References: <243384@nixpkgs.nixlore.dev> <243384.rc1263810781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243384#discussion_r1263814161
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -33,6 +33,10 @@ stdenv.mkDerivation rec {
>      mimalloc
>    ];
>  
> +  patches = [
> +    ./fix-debug-strip.patch # fix --debug-strip; https://github.com/rui314/mold/pull/1038

I did it this way specifically because the patch is actually in a fork, not the main repo or branch, and GitHub can and will garbage collect things eventually if the branch was merged and deleted, I think. Honestly the cases where it will GC is confusing, IME. (I have no clue when the next mold release will happen *or* when that patch will get merged, so it's just a precaution.)
