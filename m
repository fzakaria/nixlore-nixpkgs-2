From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_latest: move to aliases.nix
Date: Thu, 04 May 2023 17:39:52 +0000
Message-ID: <229852.r1413526339@nixpkgs.nixlore.dev>
In-Reply-To: <229852@nixpkgs.nixlore.dev>
References: <229852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229852#pullrequestreview-1413526339
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I wholeheartedly agree with the spirit of this change.

I think it makes sense to have packages that are fairly closely coupled with LLVM update their LLVM version at their own cadence and I think it makes sense that _deviating_ from `llvmPackages` is a good indicator that a package is somewhat closely coupled to LLVM. For packages in the latter category I think it's actually _better_ that they pin an LLVM version than use `_latest`; bumping LLVM in these packages can be involved and should be something maintainers of these packages can do on their own timeline (I think #213202 and #225197 are a good example of this).

I think the only potential downside to this change is: the packages that aren't super sensitive to their LLVM version that have been able to benefit _passively_ from us bumping `llvmPackages_latest` will no longer be able to do so if they're ever made to use something other than `llvmPackages`. For example: if an infrequently maintained package is made to use a newer-than-`llvmPackages` version but then isn't bumped for many years.

But as @alyssais notes, the way to mitigate this is to bump `llvmPackages` more aggressively (to reduce the need to pin to newer LLVM versions) and also to perhaps periodically try to prune uses of older LLVM package sets (as @RaitoBezarius and others have been trying to do recently).

---

I have a couple of nits (packages that aren't sensitive to LLVM version for which I _think_ we should use `llvmPackages` rather than pinning, lest we forget to update the pinned version — assuming we're okay with the version of LLVM used by these packages/aliases going backwards for a little bit) but nothing that I feel strongly about.

Reviewed-by: rrbutani <rrbutani@users.noreply.github.com>
