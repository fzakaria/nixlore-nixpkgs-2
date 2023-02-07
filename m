From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fill pkg-configPackages using a script
Date: Tue, 07 Feb 2023 21:39:38 +0000
Message-ID: <212290.c1421490560@nixpkgs.nixlore.dev>
In-Reply-To: <212290@nixpkgs.nixlore.dev>
References: <212290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212290#issuecomment-1421490560
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For now not but over time we surely need to move/remove entries because the actual files might change.

That's where the tests come in.
Also @Ericson2314 suggests using the package meta for this. This allows for a more sustainable architecture where

 - Source of truth and best quality data lives in package `meta` attribute.
 - `meta` attribute is tested in CI. OfBorg should cover this fairly well, and hydra could summarize it.
 - We periodically auto-update the [json file](https://github.com/hercules-ci/nixpkgs/blob/d8a217801e21d561e47a91ea60ec086397fc7466/pkgs/top-level/pkg-config/pkg-config-data.json) based on the latest `meta` attribute information. This serves as an index for lang2nix tools, as they need a function `module -> package`; not `package -> module`.
 - `nix-index` is only used for finding new packages that haven't received `meta` info yet. At least for the initial effort
 - In steady state, `ofborg` could force-apply the `meta` tester from https://github.com/NixOS/nixpkgs/pull/214304 to the changed/added packages that it builds, which is a check that really any package can and must satisfy anyway. When we have this, `nix-index` isn't needed anymore.

> If we would use yaml, we could work with anchors for duplicated data.

For now a JSON is better, because it can be read by Nix without it having to build anything. If yaml support is added to Nix at some point, this may be a consideration, but as a performance optimization. I doubt that we need it, as git is quite clever with deduplication and general compression. It might only save some space when unpacked, which doesn't seem like much of a problem.
