From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses-5's symlink approach to providing libtinfo.so is broken
Date: Sun, 07 Jun 2020 22:40:43 +0000
Message-ID: <89769.c640290643@nixpkgs.nixlore.dev>
In-Reply-To: <89769@nixpkgs.nixlore.dev>
References: <89769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89769#issuecomment-640290643
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does musl not like when soname != fname? I think it's a pretty common strategy when one library is replaced by another, to just symlink it, so we may see this same kind of issue elsewhere.

The copy & patchelf approach is probably the best, even if it does give some duplication (~500K).

Ncurses does have a `--with-termlib` flag that will split libncurses and libtinfo, but I don't think we want this because some things might expect libtinfo symbols in ncursesw.
