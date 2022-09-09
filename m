From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFC: Provide latest versions of some Haskell executables at the top level
Date: Fri, 09 Sep 2022 19:03:13 +0000
Message-ID: <190542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190542
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we are quite often stuck on Stackage LTS (for better or worse), we tend to get stuck with certain major versions of packages that serve as both executables and libraries. We need to follow Stackage LTS to avoid breaking builds in `haskellPackages`, but normal users may want the latest and greatest versions of certain executables – here the API stability criteria of Stackage don't really apply. Anecdotically, users ask about latest versions of

* `pandoc`
* `xmonad`
* `hledger`
* more?

The question is now: Should we provide the latest version of these packages at their top level attributes? This should be possible via the versioned attributes `hackage2nix` generates, but may require extra overrides in many cases to account for breaking changes and discrepancies with the main package set.

My personal opinion is that this is a good idea, but we need to figure out, how this would work in terms of organization. I don't want to burden us (@NixOS/haskell) with even more, maybe nontrivial work, since the current amount of work is already more than enough (especially if other responsibilities get in the way). Ideally we'd have maintainers step up for the respective packages, but they would need to be

* knowledgeable about Haskell in order to deal with build failures
* knowledgeable about the (still underdocumented) Haskell infrastructure in nixpkgs to fix said failures
* somewhat available, as build failures may crop up as we update the Haskell packages set which is on a schedule of every 1-2 weeks roughly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190542
