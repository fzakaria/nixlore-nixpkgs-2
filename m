From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] agdaPackages.standard-library: 1.4 -> 1.5
Date: Tue, 26 Jan 2021 08:56:40 +0000
Message-ID: <110830.c767399484@nixpkgs.nixlore.dev>
In-Reply-To: <110830@nixpkgs.nixlore.dev>
References: <110830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110830#issuecomment-767399484
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> **Edit:** Aha. This is because Relation.Binary.OrderMorphism has been deprecated and removed from std-lib's `Everything.agda`. As a consequence, we are no longer precompiling it; but on-demand compilation triggered by the categories library fails because of missing write permissions.

Yes, I agree that this is what happens.

> **Edit²:** I propose we upgrade standard-library to 1.5 (hence merge this pull request), but then also submit a pull request to upstream agda-categories, rendering it compatible with the new standard-library, and then update our package for agda-categories. What do you think?

I think it's better to have it the other way around. The aim is to always have a working agda library set. Every package in the following set should build: `lib.filterAttrs (name: value: (builtins.isAttrs value && builtins.hasAttr "isAgdaDerivation" value && value.isAgdaDerivation && !value.meta.broken)) agdaPackages`

So the PR to `agda-categories` should go first. Maybe they'll merge it very quickly, maybe they'll even release a new version soon. If this happens within a few days, update that as well, and we can merge both together. If it takes longer, we can temporarily point nixpkgs to the fixed fork.
