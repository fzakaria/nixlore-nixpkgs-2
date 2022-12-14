From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Wed, 14 Dec 2022 07:47:35 +0000
Message-ID: <194345.rc1048114804@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1015913085@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1015913085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1048114804
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/binarycache.section.md b/doc/builders/images/binarycache.section.md
> @@ -0,0 +1,32 @@
> [...]
> +
> +```nix
> +mkBinaryCache {
> +  rootPaths = [hello];
> +}
> +```
> +
> +- `rootPaths` specifies a list of root derivations. The transitive closure of these derivations will be copied into the cache.

I totally feel you, the PR cycle can really be exhausting.

The suggestions are just suggestions, and we're trying to find the best solution. There is no authoritative stance on the topic, this is why there is so much case-by-case bickering.

My basis of argument may be weak from your POV: just because it's done in a certain way it doesn't mean it's good. I'd rather start improving right now and do it in a principled manner on fresh material, define a rule while at it, and point people to it whenever they touch old material.

You don't have to agree, you own this code after all. Your approach is not worse in terms of results. The reason I don't favor it is that Big Bang changes are tedious to execute for a few reasons and a focused effort in that direction will probably never be prioritised because the overall payoff is small. That's the only reason I prefer temporary (even longer-term) inconsistency due to ongoing improvements over almost guaranteed permanent non-improvement.
