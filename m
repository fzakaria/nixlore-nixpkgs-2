From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile 0.14.7
Date: Fri, 16 Dec 2022 09:35:11 +0000
Message-ID: <206284.c1354458758@nixpkgs.nixlore.dev>
In-Reply-To: <206284@nixpkgs.nixlore.dev>
References: <206284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206284#issuecomment-1354458758
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In order to build the manual the build system downloads a bunch of fonts, and `bsdtar` is used for extracting them.

This would fail on a Nix build - all artifacts needed for build should be present during build time. If you wish to not include these fonts in the source code, we should download them separately and add hashes to each one. Alternatively, we can find a way to use fonts available on Nixpkgs, and tell the Sile's build system not to download fonts, and use our fonts..

> Previously failure to extract some fonts was not failing the build even though the resulting manual would be messed up.

Interesting.. A while ago I had a look on the manual and I haven't noticed it was messed up. Perhaps these were only math fonts I overlooked?
