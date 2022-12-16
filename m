From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile 0.14.7
Date: Fri, 16 Dec 2022 19:48:57 +0000
Message-ID: <206284.c1355508272@nixpkgs.nixlore.dev>
In-Reply-To: <206284@nixpkgs.nixlore.dev>
References: <206284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206284#issuecomment-1355508272
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think building the manual from disto font packages is a good idea, and it's absolutely a non-starter for the test suite. All of the fonts are version locked in our build system for a reason: even minor tweaks in fonts between revisions can and will cause layout differences in the manual, and they will cause test failures.

It's possible to re-build a serviceable manual that corresponds to what we ship on each version, bun only with the exact font versions we specify. I've been through the process of bumping fonts and checking through all the places they affect things and it's not a light chore. We can rig up some way to package the developer fonts separately as a resources package or something, but I'm not really seeing the use case yet.

We can and do build the manual in CI and post it with releases. If the PDF is generated correctly it doesn't matter what system it was generated on. If shipping it in the docs package is important why not just use that? Or use the one currently being generated ... this system of handling font resources has been around for quite some time already and Nix has been building it fine to date.
