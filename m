From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aspell: Build with ncurses
Date: Wed, 23 Feb 2022 17:02:01 +0000
Message-ID: <161212.c1049001768@nixpkgs.nixlore.dev>
In-Reply-To: <161212@nixpkgs.nixlore.dev>
References: <161212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161212#issuecomment-1049001768
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I have been trying for a while now, first using `unbuffer -p` and then looking for ANSI codes with `grep`, and then a bit with `expect`, but couldn’t get it it to work nicely with the interactive curses UI of `aspell`.

Maybe a simple
```
ldd ${aspell}/bin/aspell|grep -q curses 
```
would be enough?
