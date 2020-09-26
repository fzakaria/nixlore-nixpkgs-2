From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: Allow impure cache.
Date: Sat, 26 Sep 2020 09:08:23 +0000
Message-ID: <98813.c699465933@nixpkgs.nixlore.dev>
In-Reply-To: <98813@nixpkgs.nixlore.dev>
References: <98813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98813#issuecomment-699465933
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The author should look at naersk https://github.com/nmattia/naersk as that does a two stage compilation. One for the dependencies and another for your crate.

naerks is nice too, but the caveat is that all the dependencies are recompiled when `Cargo.lock` is modified. My experience is that even with modest projects using the async ecosystem (lots of dependencies), this generally leads to ~8 minute rebuilds on GitHub actions. For an early-stage project with quickly-changing dependencies I burned through my GH Actions minutes  in a few days ;).

So I guess it depends a bit on your CI capacity and how often you expect to make changes that affect `Cargo.lock`.

(Yes, I should get an enterprise plan or set up my own GH Actions runner ;).)
