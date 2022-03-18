From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cabal/Haskell: Importing generated path module leads to large closure
Date: Fri, 18 Mar 2022 21:10:51 +0000
Message-ID: <164630.c1072798086@nixpkgs.nixlore.dev>
In-Reply-To: <164630@nixpkgs.nixlore.dev>
References: <164630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164630#issuecomment-1072798086
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could cabal2nix be smart enough to recognize when `data-dir` or `data-files` are used and set the flag appropriately?

It [does](https://github.com/NixOS/cabal2nix/blob/c4bcf644e1c96e580b5cc697a11dc0e24a215a4f/src/Distribution/Nixpkgs/Haskell/FromCabal.hs#L120).

> Strangely, changing `data-dir` to `data-files` (w/o the `enableSeparateDataOutput` flag) also fixes the problem. shrug

You should always set `data-files`, in fact it's the primary way of doing data file distribution in cabal. `data-dir` is just the place where Cabal looks for `data-files`. More specifically, setting `data-dir`, but having an empty `data-files` does nothing.

---

That a reference to GHC is generated seems to be a weird edge case (maybe related to the fact that a `Paths_` module is re-exposed?), I'll have to look into more.
