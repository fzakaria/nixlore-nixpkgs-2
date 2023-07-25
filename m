From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Tue, 25 Jul 2023 10:26:29 +0000
Message-ID: <245322.c1649555042@nixpkgs.nixlore.dev>
In-Reply-To: <245322@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#issuecomment-1649555042
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since it looks like you touched that code so you might know, why is `assertValidity` having both `attrs` and `meta` parameters? What's the difference between `attrs.meta` and `meta`?

Oh man was this frustrating.

`attrs` is whatever was passed to `mkDerivation`.  It contains only what was passed in to `mkDerivation`, not anything that gets added to it.

`meta` is the final `meta` of the resulting derivation; it contains everything.

So for example, `attrs.meta.validity` doesn't (or shouldn't!) exist.  `meta.validity` does exist.

The reason why `attrs` has to be passed in is to prevent infinite recursion (which I was bitten by several times while writing this PR).  While you're creating the final `meta` attrset sometimes you need to reference "the `meta` that was passed to `mkDerivation`, prior to anything being added to it" because if you use the final `meta` you'll end up depending on your own results.

This is mainly because `check-meta.nix` uses a lot of `} // if x then {` constructions, and Nix attrsets are lazy in their attrvalues *but are strict in their attrnames*.

We could probably make this into a lot less of a footgun by arranging things so that the attrnames of `meta` (and its sub-attrsets) are fixed and don't depend in any way on the attrset passed to `mkDerivation`.
