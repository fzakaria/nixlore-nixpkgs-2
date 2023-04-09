From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Newsboat won't display non-ascii characters
Date: Sun, 09 Apr 2023 19:55:01 +0000
Message-ID: <194060.c1501201522@nixpkgs.nixlore.dev>
In-Reply-To: <194060@nixpkgs.nixlore.dev>
References: <194060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194060#issuecomment-1501201522
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be related with Nix's [559](https://github.com/NixOS/nix/issues/599) issue, since, by doing its workaround, the problem looks like it has gone away.

Workaround as provided in [Stack Exchange](https://unix.stackexchange.com/questions/187402/nix-package-manager-perl-warning-setting-locale-failed):
1. `nix-env -iA nixpkgs.glibcLocales`
2. `export LOCALE_ARCHIVE="$(nix-env --installed --no-name --out-path --query glibc-locales)/lib/locale/locale-archive"`
