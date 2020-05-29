From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: don't use generated luasocket
Date: Fri, 29 May 2020 21:25:32 +0000
Message-ID: <89145.c636199265@nixpkgs.nixlore.dev>
In-Reply-To: <89145@nixpkgs.nixlore.dev>
References: <89145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89145#issuecomment-636199265
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cript0nauta Are you able to explain why does the version we ship is not good enough? I mean, what has changed between the two that made the version you suggest here better?

I noticed you use `buildLuaPackage` and not `buildLuarocksPackage`. The later is not documented for as far as I know, and the differences are subtle and hard to explain. I suspect that this is why the derivation you suggest to use here works, not because it's an unstable release.

This PR reminds me of https://github.com/NixOS/nixpkgs/pull/80528 . Although it seemed promising, @teto opposed to add a secondary version of the same Luarocks package to the collection. I'm afraid I tend to agree with them, because the changes we suggest fix the issue at hand but they add up to the maintenance burden.
