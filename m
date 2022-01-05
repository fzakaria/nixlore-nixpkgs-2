From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,git}: disable new runtimes in useLLVM build
Date: Wed, 05 Jan 2022 13:30:58 +0000
Message-ID: <153463.c1005687189@nixpkgs.nixlore.dev>
In-Reply-To: <153463@nixpkgs.nixlore.dev>
References: <153463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153463#issuecomment-1005687189
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you use it, sure. I'm just a bit hesitant to backport stuff in some kind of conditional that the average nixpkgs user will never hit if there's no consumer in the stable channel.

Yes, I *do* hit this with my mobile-core work, which is based against nixpkgs-21.11; I'd rather not have to say "well, you ought to use master/unstable"... it will also break a lot of other things. I rely on the following target to work off of the same nixpkgs:
- x86_64-linux-gnu
- x86_64-linux-musl
- aarch64-linux-gnu
- aarch64-linux-musl
- x86_64-darwin
- aarch64-darwin
- x86_64-android / x86_64-linux-bionic
- aarch64-android / aarch64-linux-bionic
- x86_64-mingwW64
- js-unknown-ghcjs

... sorry, I'm doing weird cross stuff, but I'd like to have more people do this, and as such using a stable branch like 21.11 as the base would be good.
