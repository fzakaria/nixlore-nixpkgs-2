From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: accept SRI in hex and base32
Date: Sat, 16 Sep 2023 21:48:33 +0000
Message-ID: <199660.c1722323082@nixpkgs.nixlore.dev>
In-Reply-To: <199660@nixpkgs.nixlore.dev>
References: <199660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199660#issuecomment-1722323082
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tooling argument: as the original value is base16 typically, you either need to complicate the tools that generate nix expressions (conversion to base64; including humans copy&pasting so far) or those that consume the nix expressions (accept more than base64). I don't see why the first would be clearly superior.

In all cases, tools that consume some upstream manifest (be it checksum files, indexes in language-specific package managers' repositories, etc.) must extract the hash, but they know (by definition) what formats they are dealing with.

If `hash` remains SRI, tools that consume nix expressions also only have a single format to care about.  With this proposal, such tools have to know about 3 different formats, one of which is undocumented.

That's *a lot* more complexity; to put a concrete quantity on it, reliably recognising and decoding all 3 formats took me 100+ lines of Python (and a couple migraines...), and that's not a particularly verbose language. On the other hand, the conversion from a standard format (hex or base64) is pretty trivial; even in a shell script, that's just a call to `nix-hash`.

> I thought it's better to have an _option_ to keep the same format as what is published elsewhere (typically).

I honestly don't know that this matters so much:
- when updating a derivation manually, people are already either:
  - putting in `lib.fakeHash` (or equivalent) and getting the hash on first (pre)fetch; then, it's easiest if we do have one uniform format;
  - selecting the right hash(es) by hand and pasting it in: in that case, pasting it into a `nix-hash` call, or having a quick editor macro to convert, doesn't seem a lot extra work;
- if the process is (semi-)automated, the conversion becomes essentially a non-issue.

However, having a uniform format makes having automation at all, a lot easier (speaking as someone who just burnt a lot of her remaining sanity to successfully parse hashes from nixpkgs) and I believe that's what we should aim for, in terms of minimizing developer toil.

The same argument holds, I think, for people wanting to verify the correct hashes are in nixpkgs, but even *moreso* :
that kind of supply-chain integrity work only yields actual security benefits at scale (as in, one needs to check most, if not all, of the derivations they pull in) so it must be automated anyhow.

> That option has always been here through attributes like `sha256`; this PR allows to exercise it additionally with the `hash` attribute by trivial textual transformation, as I understand that uniformity in attribute names can be useful (we had issues with overriding).

Oh, OK.  That wasn't evident to me at all that this was what the proposal addresses.

I agree it would make sense to (eventually) deprecate `sha256` and similar attributes, but (as explained above) I don't think making more-complex formats (that all tooling needs to support in perpetuity) is a good way to do that.
