From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Sun, 18 Apr 2021 19:30:42 +0000
Message-ID: <119362.c822047260@nixpkgs.nixlore.dev>
In-Reply-To: <119362@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#issuecomment-822047260
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This means that the symlinks for `pkgList.nonbin` will be processed and stored twice.

Ok, updated strategy: `texmf` generates its own `ls-R` database, and the configuration files (`texmf.cnf`, `languages.dat`, etc) pop up in `$TEXMFSYSVAR`. So now the duplicate links are `share/texmf` (just the one!) and the man pages, which is acceptable I hope?
