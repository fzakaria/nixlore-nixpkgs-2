From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.2 -> 6.3
Date: Mon, 24 Jan 2022 08:29:04 +0000
Message-ID: <146685.c1019838885@nixpkgs.nixlore.dev>
In-Reply-To: <146685@nixpkgs.nixlore.dev>
References: <146685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146685#issuecomment-1019838885
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder how I missed it. The other two (`rogue` and `wyrd` do build now). The build breakage:

```
mincurses.c:345:20: error: 'TERMINAL' {aka 'struct term'} has no member named 'Nttyb'
  345 |     term = cur_term->Nttyb;
      |                    ^~
```

is the result of https://github.com/mirror/ncurses/commit/493e2f7b3fc309879f561a094fdfc15e5304b3d6 `move internals of TERMINAL structure to new header term.priv.h`. which moves `TTY Nttyb;` field out of public headers completely. I'll try to find an API substitute for it.
