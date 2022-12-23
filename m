From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add `developDerivation`
Date: Fri, 23 Dec 2022 00:12:42 +0000
Message-ID: <206915.c1363458843@nixpkgs.nixlore.dev>
In-Reply-To: <206915@nixpkgs.nixlore.dev>
References: <206915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206915#issuecomment-1363458843
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd be more inclined to approve of this if it didn't impose a cost on everyone. Can this feature be rephrased as a utility function instead of an extra attribute that appears everywhere, but is rarely used?

The version in std is a utility function, so that should be fine. I was also wondering if we should name it something like `legacyDevelopDerivation` if we really want to deprecate `nix develop` soon.



> Why do you need the exact same drv hash? I don't see why it's useful because `nix develop` doesn't build its derivation.

Just trying to ensure that we can cache, profile etc this and use it iterchangably with `nix develop` or `nix print-dev-env`. I don't know the specifics of `nix develop`s implementation other than a brief skim of its source file, so I figured an exact match would be a sane target.
