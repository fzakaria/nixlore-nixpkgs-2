From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine64Packages.unstable: 8.13 -> 8.14
Date: Sun, 27 Aug 2023 22:10:22 +0000
Message-ID: <251357.c1694773627@nixpkgs.nixlore.dev>
In-Reply-To: <251357@nixpkgs.nixlore.dev>
References: <251357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251357#issuecomment-1694773627
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m going to run nixpkgs-review on this PR with the clang 16 stdenv, but I’ll probably set it up to run overnight due to the amount of time it takes and my desire to do things with my computer this evening. That will give a better picture of what exactly is broken. My expectation is Wine staging/unstable will build, default Wine stable will remain broken due to the MinGW issue, and Wow64 may or may not be broken.

> (Hm, if we don't even have Wine on Hydra, I am not sure if it was broken before the changes…)

https://hydra.nixos.org/job/nixpkgs/trunk/wine64Packages.unstable.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/wine64.x86_64-darwin

It’s been broken on Darwin since 8.13 and 8.0.2 landed. I should get myself added to the maintainers list, so I get pinged on these updates to test on Darwin. I missed the breakage because I haven’t updated my own configs since when 8.10 was current (due to having used them to test the clang 16 stdenv and not wanting to do even more rebuilds).

> Thanks! Oh well, a pity. What you would advise to do now (waiting is a valid advice, too)?

At this point, probably just wait. If this PR is merged, it won’t make anything worse for Darwin, so if going ahead will help Linux, the other patches will fix things when Darwin is finally able to build Wine again.

Using a newer clang stdenv won’t help because it needs a version of `strip` that doesn’t crash. There’s no nice way of doing that short of bumping the llvmPackages version, which is what #241692 will do. If the bump somehow slips enough it can’t be done before 23.11, then it might be worth looking at a workaround.
