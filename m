From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Add Loop Hero dependencies
Date: Thu, 25 Mar 2021 08:10:31 +0000
Message-ID: <117287.c806452207@nixpkgs.nixlore.dev>
In-Reply-To: <117287@nixpkgs.nixlore.dev>
References: <117287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117287#issuecomment-806452207
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i'm not a maintainer of this package so i don't know why my review was requested and not the actual maintainers... that being said, why is `openssl` removed from the nativeOnly dependencies? does this cause any issues with games that depend on it? (does anyone actually use steam nativeOnly?)

That's because `openssl = openssl_1_1` on relevant platforms. I specified the version of `openssl` explicitly as games were already compiled for a specific version of OpenSSL, and updating OpenSSL could break those games.

There are two lists, one of those has dependencies that are used for both steam and native, the other one has native only dependencies. This removed `openssl` from native only list as it was moved to the list used by both Steam and native. The reason why there is a separate list for native dependencies only is that Steam itself vendors certain popular libraries, and those versions may be more compatible with Steam games. That's however not the case for OpenSSL 1.1, Steam only vendors OpenSSL 1.0.2 which has different soname.

As for OpenSSL 1.0.2, it's provided by Steam runtime, so Steam games can depend on its existence, however games that were designed to run outside of Steam shouldn't be using it as newest version of Ubuntu doesn't even include a package for OpenSSL 1.0.2, as such, it shouldn't be on native list.
