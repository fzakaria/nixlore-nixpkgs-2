From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Mon, 23 May 2022 21:27:05 +0000
Message-ID: <173937.c1135153092@nixpkgs.nixlore.dev>
In-Reply-To: <173937@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#issuecomment-1135153092
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed autoconf, as it really is unneeded.

> Remind me, why not use submodules as in #120352 ?

I would like to avoid using submodules if that's realistic. In this case, I think it is: we can provide our own `asio` and `gtest` instead of using vendored ones, which increases re-usage. This also lets us use native Github backend instead of the `fetchGit` one, which, as I understand it, is preferrable.

There's, however, an argument for using submodules in this case: all the dependencies are vendored, so it might be a good idea to match versions. Speaking of that, `gtest` we have is of the same version, but the `asio` we have is of version 1.16.1 compared to vendored 1.18.2 and upstream's 1.22.1. Hope it doesn't cause invisible problems! Might be best to consult with upstream about that (and also to bump our `asio`'s version).
