From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] agdaPackages.standard-library: 1.4 -> 1.5
Date: Tue, 26 Jan 2021 05:11:08 +0000
Message-ID: <110830.c767300084@nixpkgs.nixlore.dev>
In-Reply-To: <110830@nixpkgs.nixlore.dev>
References: <110830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110830#issuecomment-767300084
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test run succeeded just fine! :-)

However, I noticed a problem with the categories library. After upgrading to stdlib 1.5, its compilation fails with:

```
 Checking Categories.Adjoint.Instance.0-Truncation (/build/source/src/Categories/Adjoint/Instance/0-Truncation.agda).
  Checking Categories.Category.Construction.0-Groupoid (/build/source/src/Categories/Category/Construction/0-Groupoid.agda). 
  Checking Categories.Category.Instance.Groupoids (/build/source/src/Categories/Category/Instance/Groupoids.agda).
  Checking Categories.Functor.Instance.0-Truncation (/build/source/src/Categories/Functor/Instance/0-Truncation.agda).
 Checking Categories.Adjoint.Instance.01-Truncation (/build/source/src/Categories/Adjoint/Instance/01-Truncation.agda).
  Checking Relation.Binary.OrderMorphism (/nix/store/0wbmxylcp4mjm40ghj6rf7d1lhafly9s-standard-library-1.5/src/Relation/Binary/OrderMorphism.agda).
Failed to write interface /nix/store/0wbmxylcp4mjm40ghj6rf7d1lhafly9s-standard-library-1.5/src/Relation/Binary/OrderMorphism.agdai.
/build/source/src/Categories/Adjoint/Instance/01-Truncation.agda:11,1-60
/nix/store/0wbmxylcp4mjm40ghj6rf7d1lhafly9s-standard-library-1.5/src/Relation/Binary/OrderMorphism.agdai:
openBinaryFile: permission denied (Permission denied)
builder for '/nix/store/98q18lp471h0mzj79afxqspz82i1375d-agda-categories-0.1.4.drv' failed with exit code 1
cannot build derivation '/nix/store/ippc4pcj16qmdsa879qb9f7cp63mgi7a-libraries.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3crj84m1avs17ljgsm4v6nby16y0272m-agdaWithPackages-2.6.1.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3crj84m1avs17ljgsm4v6nby16y0272m-agdaWithPackages-2.6.1.2.drv' failed
```

You should be able to reproduce this with

    $ nix-shell -I nixpkgs=https://github.com/iblech/nixpkgs/archive/patch-agdastdlib15.tar.gz -p "agda.withPackages (p: [ p.standard-library p.agda-categories ])"

I will try to look into that tomorrow (but can't promise).

**Edit:** Aha. This is because Relation.Binary.OrderMorphism has been deprecated and removed from std-lib's `Everything.agda`. As a consequence, we are no longer precompiling it; but on-demand compilation triggered by the categories library fails because of missing write permissions.

**Edit²:** I propose we upgrade standard-library to 1.5 (hence merge this pull request), but then also submit a pull request to upstream agda-categories, rendering it compatible with the new standard-library, and then update our package for agda-categories. What do you think?
