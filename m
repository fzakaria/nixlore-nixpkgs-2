From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/source-types.nix: remove redundant sourceType
Date: Wed, 08 Jun 2022 00:37:33 +0000
Message-ID: <175498.c1149316578@nixpkgs.nixlore.dev>
In-Reply-To: <175498@nixpkgs.nixlore.dev>
References: <175498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175498#issuecomment-1149316578
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in many cases a file we download _contains_ binary elements, but we don't _use_ them.

If you're sure those binary elements aren't used in building the package's derivation outputs, then they are not relevant to the package's [`sourceProvenance`](https://github.com/NixOS/nixpkgs/blob/a785565fb9f75c7361232b3da1c4384e8f0da8a2/doc/stdenv/meta.chapter.md?plain=1#L255):

> The value of a package's `meta.sourceProvenance` attribute specifies the provenance of **the package's derivation outputs.**

If you're unsure, or want to guard against future changes, a good solution is to simply *delete* the unused elements before building, for example in `postUnpack`.  That's what I did in #174691 which was a much more serious situation affecting `meta.license` -- not only were we not building the binary from source, *the source code was not even available*.

> Ideally using a design that is able to be ported back to the licenses system if it's successful.

That's extremely unrealistic.  The `meta.license` system is in such widespread use that making any kind of breaking change is excruciatingly painful.  I doubt any kind of backwards-incompatible change will ever be made to it.


> I realize this, but it still doesn't mean source types should diverge unless they are _explicitly_ better

I agree.

I think that the simplification proposed by this PR is _explicitly better_ (otherwise I wouldn't have opened it!)
