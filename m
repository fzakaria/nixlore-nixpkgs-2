From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: Update extensions and packages
Date: Fri, 04 Feb 2022 12:30:39 +0000
Message-ID: <158098.c1029944707@nixpkgs.nixlore.dev>
In-Reply-To: <158098@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098#issuecomment-1029944707
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I think two things :)

1. ~~We should probably change the declaration of buildPecl as well to expect that input and if it doesn't exist -> fall back to previous behavior (this should be fairly easy to do)~~ (not needed)
2. ~~I think if/when we do such a change, we should do it without the package version changes. Because if we do it without changes of versions/hashes and made correctly, we should be able to get it to zero (or very close to zero) rebuilds in the builder bot to easily confirm that it doesn't have any side-effects :)~~

So my comments is based on the assumption of 1 where I thought we needed to change the build function, it turns out that we don't and it accepts the `src` attribute but has a fallback to building a src attribute from `pname` and `version`.

This makes that both of my thoughts doesn't really matter that much because it's a low risk change to begin with. We can go ahead and bump things and provide `src` attributes.
