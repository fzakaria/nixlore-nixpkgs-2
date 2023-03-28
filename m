From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] octave: 7.3.0 -> 8.1.0
Date: Tue, 28 Mar 2023 10:39:05 +0000
Message-ID: <223237.c1486620216@nixpkgs.nixlore.dev>
In-Reply-To: <223237@nixpkgs.nixlore.dev>
References: <223237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223237#issuecomment-1486620216
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the build of `octave.withPackages` with one of those failing packages and with `--disable-lib-visibility-flags` and it didn't help with the `verror` issue..

It seems that the fix is simple:

https://sourceforge.net/p/octave/parallel/ci/a6f7afbb598e80b27433b041a54a4b8d77f490f7/tree/src/error-helpers.h?diff=be599f1d43a757953fd6f1738814be1e973e53f6

We'll need to iterate all of these packages and fix the issue ourselves so it seems, until there are new releases..
