From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Mon, 13 Jun 2022 12:43:48 +0000
Message-ID: <176661.c1153868016@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1153868016
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode, does the new build command have a similar option to `--check`? That should normally rebuild rather than substitute even if it's already in the store.

I think `--rebuild` does the same thing. It rebuilds the derivation then compares it to the original. That succeeds; but, as far as I know, it’s not doing a bootstrap of stdenv (because none of the inputs changed).

> Those errors don't look good though, it seems that stdenv doesn't even build on master?

That’s the way I read it, assuming disabling substituters is a supported scenario. Is there a better way of forcing a bootstrap of stdenv? I tried changing the name of bootstrapTools in its derivation this morning, and stdenv is rebuilding now, but that seems kind of hacky.
