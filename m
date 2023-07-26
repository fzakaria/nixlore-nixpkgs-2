From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage fails to build pdfkit
Date: Wed, 26 Jul 2023 12:07:46 +0000
Message-ID: <244285.c1651678377@nixpkgs.nixlore.dev>
In-Reply-To: <244285@nixpkgs.nixlore.dev>
References: <244285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244285#issuecomment-1651678377
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I set forceGitDeps = true, then I get the following error from npm:

Setting `makeCacheWritable = true` should fix that problem specifically but there are more issues which the git deps error is warning will probably be the case

> The error messages are good enough at explaining why it's a problem, but I don't know how to fix it. I'd appreciate some help!

So the problem specifically is:
* dl-librescore depends on pdfkit as a git dep rather than registry dep
* pdfkit doesn't have a npm lockfile (only a `yarn.lock`)
* npm requires dev dependencies for git deps that have install scripts (which pdfkit has)
* npm does not lock transitive dev dependencies at all, so without an upstream npm lockfile then there just is no (npm) lock information for these required dev dependencies

There's only so much we can do downstream about this, but we have had some ideas for how to deal with mixed lockfiles (like having a yarn.lock in a git dev dep with install scripts), but it'll be a good while before we get around to implementing such a thing (since it's more in the "nice to have" rather than "required for many packages" sort of thing)

As for what you can do about it now, here are some options:

1. Patch `dl-librescore` to depend on `pdfkit` only as a registry dep rather than git dep
2. Patch out install scripts from `pdfkit`
3. If `dl-librescore` really needs an unreleased version, pester `pdfkit` to make a new release and then have `dl-librescore` depend on `pdfkit` as a registry dep similar to option 1

I wish I had better news for you, but npm is kinda hell in regards to git deps :(
