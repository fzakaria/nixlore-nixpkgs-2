From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update glibcLocales more often?
Date: Wed, 23 Nov 2022 22:18:02 +0000
Message-ID: <202548.c1325720938@nixpkgs.nixlore.dev>
In-Reply-To: <202548@nixpkgs.nixlore.dev>
References: <202548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202548#issuecomment-1325720938
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice to be able to use the new locale data version as soon as it's available, but currently glibcLocales and glibc share the same source so this is tied to updating glibc, which may take a while (the https://github.com/NixOS/nixpkgs/pull/188492 is still a draft, and updates to a version that still does not include the mentioned commit).

I suggest asking upstream to backport unicode changes at least to 2.36 release branch (and possibly to `2.35` release branch). Then it would be natural for distributions to update to it sooner.

I would say using out-of-sync `localedata/` primarily causes surprise to users when locale behaviour changes (for better or worse). Currently upstream ties these potentially breaking changes to next major release and that is somewhat expected for users. Shipping these changes earlier might cause hard to track down surprises.

On top of that `localedata/` is not enough touse separately. `locale/` would like to have to go in sync and that sometimes relies on other glibc internals.Sounds a bit fragile to use it safely.

We should upgrade glibc more frequently :)
