From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: "infinite recursion encountered" if config.checkMetaRecursively
Date: Sat, 08 Oct 2022 20:23:34 +0000
Message-ID: <193296.c1272391719@nixpkgs.nixlore.dev>
In-Reply-To: <193296@nixpkgs.nixlore.dev>
References: <193296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193296#issuecomment-1272391719
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the part about documenting the option: what would be any use cases where one would want this default to false? I'd really like to see that option gone.

This somewhat comes down to [this sentiment](https://github.com/NixOS/nixpkgs/pull/194058#issuecomment-1264634611) in that if the performance impact is determined to be an unreasonable burden, you keep the option off by default but have a `do-extra-checks` option that is typically only enabled at CI / PR review time. I however don't feel that we need both `checkMeta` and `checkMetaRecursive` in this scenario, they could just be merged into one option - even if meta type-checking is switched on by default again, the option can remain to toggle the extra CI checks (recursive behaviour) without being explicitly named `Recursive`.

But if there's no meaningful impact, there's no reason to expose an option to switch it off!

> Also, how about having `available` and `availableRecurseDependencies` (name suggestions welcome)?

Maybe? I might suggest `valid` (non-recursive) and `available`, which are already used in `checkMeta`.

But the more I think about it, what purpose does non-recursive availability even provide? For example, some JDK stuff uses `enableJavaFX ? openjfx.meta.available` to determine whether it can use JFX, and IIRC this check only worked properly when `checkMetaRecursive` is enabled - it produced a broken JDK on some platforms when it was off (which it is by default). The obvious use of `available` is to check whether a derivation can be evaluated and is expected to build properly - why would you ever want to subject yourself to the false positives that crop up from the check not being recursive?

Yes, non-recursive `available` is obviously more efficient, but if you actually use it for anything, you're making assumptions that you really shouldn't be making. We should probably just scrutinize how and when availability is used rather than worrying about whether it's maximally efficient.
From this perspective, `checkMetaRecursive = false;` is an optimization that makes `meta.available` unreliable and useless (and therefore shouldn't be optional), while `checkMeta = true;` is a superficial/sanity type check that is optional to enable when you know that all of its inputs are well-formed. One is actual functionality (or a faulty optimization depending on how you look at it) while the other is a linter pass :stuck_out_tongue:
