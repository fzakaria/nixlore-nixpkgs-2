From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add mkPostMerge
Date: Sun, 30 Jan 2022 08:35:28 +0000
Message-ID: <157070.c1025095911@nixpkgs.nixlore.dev>
In-Reply-To: <157070@nixpkgs.nixlore.dev>
References: <157070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157070#issuecomment-1025095911
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think enforcing strictly defined ordering would just end up creating a worse problem than this solves.

I disagree. Without a strictly defined ordering, it's not safe to change the order of imports and won't allow us to fix the weird order in which definitions are currently processed. Some things are getting reversed, as of now.
Allowing such entropy into the module system will make it much more fragile.

> If multiple modules make use of this feature

This is what we shouldn't do. `mkPostMerge` / `mkTransform` do not compose well by their very nature.

> it would most likely be perfectly fine to apply the multiple functions in any order.

This would indicate that we don't need the power of functions, but something weaker instead, such as the merging we have or any other commutative operation. Composition of arbitrary functions is not commutative.

>  I think there is no good solution to the problem and it's best to just allow the functions to be applied in the order they appear.

No, it breaks the goals of the module system. The solution is no good when it just allows the functions to be applied in any order they appear.

When I wrote my version of it, what I had in mind is that end users would use it in cases where they want to reuse the default, as the main use case, then generalize it to other valid priority combinations. Although it is a semantically valid solution, it steepens the learning curve when users start writing their own modules, or modules for Nixpkgs, where this feature must not be used, as it makes such modules harder to reuse and combine with other modules that may or may not use it.

Instead, we should improve the modules that would invite the use of this feature, because by adding this feature, we allow those hard to use options to remain unfixed, moving both NixOS and the module system in a direction that's more fragile and complex, and less composable/reusable.
