From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: okular: build poppler with NSS to enable PDF signing
Date: Tue, 27 Apr 2021 19:57:10 +0000
Message-ID: <120928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120928
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Feature Request**

Once #120514 is merged, we have an *okular* version that finally supports cryptographically signing PDFs – in theory.
The signature stuff requires *poppler* to be built with *nss* support. That is currently only the case for *poppler_utils*, but not for the poppler passed to the okular derivation.
For testing, I've modified poppler to always build against nss and have then built okular from #120514. This resulted in working signature support in okular.

I'd really like to have an *okular* in NixOS 21.05 that comes with signature support enabled by default. So the main question is how to modify poppler and/or okular to do so.
- unconditionally enable nss in poppler: simple, but increases closure size of all packages using poppler
- build okular against *poppler_utils*: reuses existing poppler flavor, but might not make sense from a semantical point of view
- introduce additional `withNss` flag to poppler, override the poppler passed to okular to activate this flag: does not affect non-okular users, but okular users will have 2 almost identical build flavors of poppler in their store

For verifying whether okular has successfully been built with signature support, go to *Settings -> Configure Backends -> PDF* and see whether certificate settings appear in there.

I'd like to hear the ideas of okular and poppler maintainers.

**Notify maintainers**

@ttuegel @jtojnar @turion

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [okular, poppler]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120928
