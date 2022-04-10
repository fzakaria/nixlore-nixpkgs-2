From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Sun, 10 Apr 2022 15:26:06 +0000
Message-ID: <168113.c1094296940@nixpkgs.nixlore.dev>
In-Reply-To: <168113@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#issuecomment-1094296940
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems like a sharp edge that people could easily cut themselves on. In fact, that has already happened: in `linux/kernel/common-config.nix` there is a test which will always fail:
> 
> ```
>   (stdenv.hostPlatform.isPower && stdenv.hostPlatform.is64bit)
> ```
> 
> Let's rename the predicate to `isPower32BigEndian` since that's what it really checks. This predicate is used in only three places: ghc, linux/kernel, and nixos's `iso-image.nix`.

`isPower != isPowerPC`, though, so this would succeed for `powerpc64` and `powerpc64le`, as `isPower` checks the CPU family?!
