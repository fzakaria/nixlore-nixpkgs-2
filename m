From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibcLocales: locale-archive not reproducible
Date: Sat, 29 Jul 2023 13:00:35 +0000
Message-ID: <245360.c1656725344@nixpkgs.nixlore.dev>
In-Reply-To: <245360@nixpkgs.nixlore.dev>
References: <245360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245360#issuecomment-1656725344
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU locale generation consists of roughly 2 steps:
1. parallel building of individual locales with `localedef` calls (`build-one-locale` macro in `glibc`'s  `localedata/Makefile`)
2. final merge into `locale-archive`

[1.] Should not depend on the order of excution (but might depend on the environment?)
[2.] Should not either as it's ran after `[1.]` complete (but might depend on file list on disk?)

I hope for a simple bug somewhere in `glibc's` `Makefile`.
