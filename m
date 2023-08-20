From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: only apply raspberry pi patches to raspberry pi builds
Date: Sun, 20 Aug 2023 16:55:34 +0000
Message-ID: <146634.c1685329592@nixpkgs.nixlore.dev>
In-Reply-To: <146634@nixpkgs.nixlore.dev>
References: <146634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146634#issuecomment-1685329592
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main issue here is that buildUBboot is assumed to be an external interface, while in reality it is an internal interface being exposed. It may have been exposed such that callPackage was able to provide buildUBboot to the few U-Boots that were once defined in external files. It is from before I started maintaining U-Boot.

I feel it's useful and should be kept around. Being able to follow the instructions [here](https://nixos.wiki/wiki/NixOS_on_ARM#The_easiest_way) to get a uboot binary immediately without any concern around figuring out dependencies or cross compilers is hugely useful and reduces barriers to people interested in porting new boards. 

To that end, this patch gets in the way of anyone who wants to build against upstream uboot, or some vendor fork, or in-tree with a flake with `src = ./. ;`, and at the very least they should have an escape-hatch without being forced to modify their nixpkgs pointer to modify the function. There have now been two separate PRs around this because people have been in this situation.

> We (overall, not we people in this discussion) had the discussion about applying patches in the past, and the preferred option was to always apply patches all the time, to better dogfood them, rather than accidentally cause partial build failures.

Fair concern, but particularly for the rpi, which is (guessing here) by-far the most common arm board that people are using, I am not sure it will go unnoticed for long. 

> I understand we need a solution to this issue, but I really believe this is not the way forward. Mainly because this is pushing aside the real issue that at some point in the future we may need to apply "for Nixpkgs" patches, and at that point the issue comes back.

IMO the preference should always be to not apply patches unless absolutely necessary and I'm not sure it's right to plan for a prolonged period of needing to apply "for nixpkgs" patches -- for this particular patch, upstream probably won't take it, but in other cases I think there's a strong likelihood that if nixos needs it, they'll just take the change straight-up. 

For this particular patch, maybe upstream would accept a patch that does:

```
#ifndef ENV_MEM_LAYOUT_SETTINGS
#define ENV_MEM_LAYOUT_SETTINGS [...]
#endif
```

And then we can pass it from make?
