From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php/generic: Allow to extend PHP_INI_SCAN_DIR
Date: Mon, 21 Jun 2021 11:28:03 +0000
Message-ID: <125405.c864958263@nixpkgs.nixlore.dev>
In-Reply-To: <125405@nixpkgs.nixlore.dev>
References: <125405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125405#issuecomment-864958263
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks some things, because php is, as usual, absolutely brain-dead.

Having the same path in `PHP_INI_SCAN_DIR` multiple times leads to the same extensions being loaded multiple times, which prints a bunch of warnings and completely breaks at least `dom.so`. We observed this with the tt-rss updater.

The reason this happens after this PR is that sometimes a wrapped php script can execute another wrapped php script, so with `--prefix`, the path gets prepended again and ends up like described above.

Since this fixes an issue, just reverting is probably not an option, but as is, this is sadly also broken. Which is especially bad, since it was backported, so a breaking change made it to release…
