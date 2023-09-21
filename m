From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Write meta attribute as JSON into the derivation
Date: Thu, 21 Sep 2023 12:27:06 +0000
Message-ID: <256296.c1729467413@nixpkgs.nixlore.dev>
In-Reply-To: <256296@nixpkgs.nixlore.dev>
References: <256296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256296#issuecomment-1729467413
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After Domen posted this PR in #slsa:nixos.org a quick exploratory discussion ensued between @RaitoBezarius and myself the outcome of which I want to resume here:

- More than a question of metadata storage, it can be considered a question of cache storage (since the SBOM data will be reproducible)

- That renders the question addressed by this PR one of a cache storage implementation

- `.drv` for the reasons mentioned above and also from its principle design as "build recipes", may be a very unsuitable implementation of such a cache

- other options to implement such a cache would be:
  - the local cache in the sql database, as proposed by @shlevy 
  - a remote cache, i.e. sbom.cachix.org / sbom.nixos.org

Using `.drv` as a cache implementation still seemed unsuitable to us even if using it could lead to a quick "make it work" improvement of ecosystem outcomes by potentially improving overall security.

The reasons it seemed unsuitable even under this angle mostly stems from:
- `.drv` was not designed to be a cache layer / metadata transport layer even if placing something into a `drv` has all the effects of a cache via Nix' build cache
- this may set a precedent that can lead the community in the wrong architectural direction from which it may be difficult to recover. Related questions may be asked, such as: Do we have the governance in place to follow up and correct the implementation and ensure proper migration later? We answered that question such that we remained in favor of _not_ setting that precedent. We did not validate if similar precedents already exist, though.
- an independent (metadata) cache layer implementation may emerge in a sandbox (whether remote or in sqlight) to validate all assumptions and use cases and a later settling _inside_ Nix or Nixpkgs is a reasonable alternative path forward

I hope I did capture the outcomes appropriatly and that our findings are well received.
