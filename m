From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Mon, 19 Jun 2023 23:37:05 +0000
Message-ID: <237439.rc1234554907@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1229732651@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1229732651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1234554907
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unit-files.nix b/pkgs/top-level/unit-files.nix
> @@ -0,0 +1,105 @@
> [...]
> +  #
> +  # but this has rather poor evaluation performance for a large number of shards.
> +  # This is because `l // r` has complexity O(l + r) with l and r being the number attributes on the left and right side respectively.
> +  # So e.g. if we have n shards each with m entries, the above fold would be evaluated like this:
> +  #     /\     O((n-1)m + m) = O(nm)
> +  #    ⋰  m    ... (n times)
> +  #   /\       O(2m + m)     = O(3m)
> +  #  /\ m      O(m + m)      = O(2m)

No, consider the almost finite sequence u_n^k = kn if n <= k else 0.
All u_n^k are O(kn) where k is a fixed constant.
But sum of u_n^k is not an O(n^2) because you cannot bound uniformly the constant for all k

(Example written quickly, I am not totally sure it works but it sure feels a counterexample)

---

EDIT:

What I really want to say is that: $\sum\limits_{k=1}^n O(k) \subset O(n^2)$ means there is a constant $C$ such that $\sum\limits_{k=1}^n O(k) \leq Cn^2$ for $n$ big enough (more than $n_C$ let's say).

To prove this, you need to be able to get the constants of each $O(k)$ in the sum and ensure that you can take "the max $n$" (you'll have $n_1, \ldots, n_n$ $n$ such that the constant apply), but such "max" (or sup really, it's not a finite number of $n$) doesn't exist as the sequence of $n$ is not necessarily bound.

The counterexample above tried to build such a sequence, but writing this on a phone, I think I didn't write the correct counterexample.
