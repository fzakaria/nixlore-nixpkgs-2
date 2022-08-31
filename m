From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Wed, 31 Aug 2022 13:05:49 +0000
Message-ID: <186112.c1232913234@nixpkgs.nixlore.dev>
In-Reply-To: <186112@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#issuecomment-1232913234
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've force-pushed an update that [pre-fetches the dependencies](https://github.com/NixOS/nixpkgs/pull/186112/files#diff-2f026d1cdbccd3750e16cdc017c410d482c753876590df62cdc6a48d69644aefR12-R29) that manticore normally downloads itself during the build.

I spent a long time trying to re-use nixpkg's existing icu/re2/libstemmer packages in buildInputs, but couldn't persuade cmake's find_package to find them.

See [here](https://github.com/manticoresoftware/manticoresearch/blob/9df3a72964dd12f31df450301f618d013ee719c4/cmake/GetRE2.cmake#L35-L36) for an example place where manticore is trying to use them. Let me know if there's a better way of handling it than how we currently are.
