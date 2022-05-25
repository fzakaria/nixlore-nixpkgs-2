From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.twisted: remove dropin.cache files
Date: Wed, 25 May 2022 05:36:54 +0000
Message-ID: <174239.c1136747861@nixpkgs.nixlore.dev>
In-Reply-To: <174239@nixpkgs.nixlore.dev>
References: <174239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174239#issuecomment-1136747861
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda this builds successfully for me given the following use case:
```
$ export NIX_PATH=nixpkgs=https://github.com/dotlambda/nixpkgs/archive/26e87ed448716fd5a245ad9bb9a2c8dfe0c11637.tar.gz
$ nix-build -E "with (import <nixpkgs> {}); python3.withPackages (pypkgs: with pypkgs; [magic-wormhole-transit-relay magic-wormhole-mailbox-server])"
# Putting this into a nix-shell also worked for me and calling something like `twist wormhole-mailbox`
```
---

Other thoughts on the thread:

> Can we make the hook so that it only runs in the final env? Would it make sense to invest time into building a hook which combines the different caches from different files which we before separated?
>
> Something like:
>
>   - move the dropin cache in postFixup to a location containing pname
>   - combine them in the env again into one

Could we make a hook for the final env that generates a new `dropin.cache` based on whats in the python env and then ensure that this `dropin.cache` is in the same env? if thats possible? It doesnt seem like twisted is too picky about where the `dropin.cache` is. But combining the existing caches seems to negate the benefits from what @exarkun mentioned. The docs mention how to create the `dropin.cache`[^0] as well:
```
from twisted.plugin import IPlugin, getPlugins
list(getPlugins(IPlugin))
```
> How important is that cache in terms of performance? Are we loosing seconds or a few ms? Does it actually matter when people run magic-wormhole or just for the tests?

Good questions, I'm not particularly sure either. There's some hints from the docs around performance impacts, see below:

From the docs [^0]: `While these applications will still run and find correct plugin information, they may run more slowly than they would if the cache was up to date, and they may also report exceptions if certain plugins have been removed but which the cache still references.`

[^0]: https://docs.twistedmatrix.com/en/twisted-22.4.0/core/howto/plugin.html#plugin-caching
