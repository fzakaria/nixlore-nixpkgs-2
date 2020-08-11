From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: make fit for flakes
Date: Tue, 11 Aug 2020 04:51:29 +0000
Message-ID: <95137.c671723297@nixpkgs.nixlore.dev>
In-Reply-To: <95137@nixpkgs.nixlore.dev>
References: <95137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95137#issuecomment-671723297
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did the following
> 
> ```
> ./result/bin/nix-prefetch fetchFromGitHub --owner b4b4r07 --repo enhancd
> warning: unknown setting 'experimental-features'
> warning: unknown setting 'experimental-features'
> The fetcher will be called as follows:
> > fetchFromGitHub {
> >   owner = "b4b4r07";
> >   repo = "enhancd";
> >   rev = "f0f894029d12eecdc36c212fa3ad14f55468d1b7";
> >   sha256 = "0000000000000000000000000000000000000000000000000000";
> > }
> 
> sha256-y/NZN1lRirO24jDT90ozz65sWgi1Sqp6H5JYOYZyYuI=
> ```
> 
> I guess the warning is because this expression has the stable nix wrapped while my system is using `nixUnstable`.
> 
> Also doing [msteen/nix-prefetch@4b5373e](https://github.com/msteen/nix-prefetch/commit/4b5373e0a96ada9318759d215ab6f4336ceb0dd3) in this expression would alleviate this, wonder what your thoughts are on this.

Adding nixUnstable to the path won't work because command line flags are not compatible with this nix-prefetch.
