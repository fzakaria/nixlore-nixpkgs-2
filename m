From: "thlr1" <thlr1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Erlang 24 fails to build with default openssl package
Date: Mon, 13 Mar 2023 10:16:17 +0000
Message-ID: <218575.c1465864286@nixpkgs.nixlore.dev>
In-Reply-To: <218575@nixpkgs.nixlore.dev>
References: <218575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218575#issuecomment-1465864286
X-GitHub-Login: thlr1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, thank you for your answers.

> its possible that some distributions haven't switched to openssl 3, so your precise version of erlang will build and work, its not the case for distributions that have switched

I am on NixOS here therefore the version of `openssl` that is used here is the one provided in the nixpkgs definition.

> erlang team have introduced support for openssl3 in latest 24 release. this doesn't mean all 24 releases build with openssl 3.

This part especially makes more sense to me now.

> Nixpkgs only promise that the erlangR24 works if used as is. Here you inject your own version so all bets are off

I had a gut feeling about this but I wasn't sure what the behavior was there, thanks for confirming.

I guess I am just annoyed that I can't simply write `version = 24.1.7` and have it work right out of the box. Would it be possible to choose the right version of `openssl` (it's just a matter on choosing `openssl_1_1` over `openssl`) depending on the given erlang version we want to build? Unless explicitly overwritten by the user.
