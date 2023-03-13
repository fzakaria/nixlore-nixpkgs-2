From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Erlang 24 fails to build with default openssl package
Date: Mon, 13 Mar 2023 14:01:58 +0000
Message-ID: <218575.c1466201225@nixpkgs.nixlore.dev>
In-Reply-To: <218575@nixpkgs.nixlore.dev>
References: <218575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218575#issuecomment-1466201225
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to choose the right version of `openssl` (it's just a matter on choosing `openssl_1_1` over `openssl`) depending on the given erlang version we want to build? Unless explicitly overwritten by the user.

in theory yes, all you have to do is to make one derivation per version and precise the version of openssl in its inputs.

In practice, we will not do that in nixpkgs. If someone wants to offer it, they are free to do so, it is not that hard. But nixpkgs already maintain at least 3 versions of erlang, with multiple inputs, to the point that I think we have a good dozen different versions and flavors available.

At this point, you better override yourself or use your own derivation. We already have enough problems keeping this running.

Part of the problem here is that C is atrocious at defining dependencies (it cannot) and versions, so we have to do it by hand in nix. And that is a maintainer nightmare.
