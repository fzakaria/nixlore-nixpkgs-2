From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile 0.14.7
Date: Fri, 16 Dec 2022 13:45:52 +0000
Message-ID: <206284.c1354802576@nixpkgs.nixlore.dev>
In-Reply-To: <206284@nixpkgs.nixlore.dev>
References: <206284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206284#issuecomment-1354802576
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In order to build the manual the build system downloads a bunch of fonts, and `bsdtar` is used for extracting them.
> 
> This would fail on a Nix build - all artifacts needed for build should be present during build time. If you wish to not include these fonts in the source code, we should download them separately and add hashes to each one. Alternatively, we can find a way to use fonts available on Nixpkgs, and tell the Sile's build system not to download fonts, and use our fonts..

Substitute fonts are not really a viable option, the manual demonstrates specific features of specific fonts in various languages. Downloading them in advance would work fine but there a small handful (see `DOCFONTFILES` variable in `Makefile-fonts`). The source URLs are all listed there too, it would be a matter of downloading and extracting the right files to either .sources (for archives) or .fonts (for direct font downloads). SILE's build system doesn't care about hashes as long as the expected files exists it won't try to download them. I suppose I could rig up something upstream so that we could have a devel-sources bundle included with releases that would include all the 3rd party fonts needed for building the manual and/or running the test suite.

> > Previously failure to extract some fonts was not failing the build even though the resulting manual would be messed up.
> 
> Interesting.. A while ago I had a look on the manual and I haven't noticed it was messed up. Perhaps these were only math fonts I overlooked?

Math yes, code samples another, but also the docs for a number of packages demonstrate things in various other languages with specific font requirements to demo various features.

In other news, why build the manual in the Nix build at all? It can just be skipped `--without-manual`, then if you really want a copy for the docs package just download it. A copy is posted on all releases alongside the source archive.
