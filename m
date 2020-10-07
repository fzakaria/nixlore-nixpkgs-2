From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix picard crash: use consistent qt5 version
Date: Wed, 07 Oct 2020 13:28:49 +0000
Message-ID: <99465.c704936125@nixpkgs.nixlore.dev>
In-Reply-To: <99465@nixpkgs.nixlore.dev>
References: <99465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99465#issuecomment-704936125
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh then what solution do you suggest? Use `callPackage` with `{ qt5 = qt514;}`? That would break once the `pythonInterpreters` will _not_ be overridden. The current state of things is that an entire set is overridden, the override is almost completely hidden from packagers, and everyone are expected to know about the override and comply with `{qt5 = qt514;}` when needed? This is very uncooperative, not to mention the fact that [it seems](https://github.com/NixOS/nixpkgs/pull/98197) as if `qutebrowser` is the only python package that really needs `qt514` and can't use `qt515`? Are we overriding the entire `pythonInterpreters` and breaking other packagers only to spare an override from 1 package?
