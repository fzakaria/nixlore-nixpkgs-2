From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Wed, 27 Sep 2023 09:25:27 +0000
Message-ID: <255547.c1737035567@nixpkgs.nixlore.dev>
In-Reply-To: <255547@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#issuecomment-1737035567
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think that a DAG would be better.
 1. The fact that one *can* specify a constant for `order` is a footgun.
 1. [`order` defaulting to `1000 + i * 10`](https://github.com/NixOS/nixpkgs/blob/57b5f1e3521e8626573eed9624b432818d345741/nixos/modules/security/pam.nix#L596) raises eyebrows:
  a. What if I refer to more than 10 rules to be in order after each other (using the `... + 1` mechanism suggested)? Looks like I would get two rules with the same `order` value.
  b. What if I create more than 1000 / 10 rules? Again, it looks like I would get two rules with the same `order` value.
 1. How are rules with the same `order` value placed? If there's no tie-breaking, I fear that this will be done non-deterministically, or at least the user loses control of whichever deterministic process does the ordering.

@rissson could you please explain or give an example for an "inconsistent ordering"? Generally, if the order implied by the DAG is not total, then yes, there are multiple ways of manifesting the rules in a sequence. But in that case, one can add an edge. And some deterministic tie-breaking should be considered. However, you get similar (the same?) issues with just numbering (see (2.) and (3.) above).
