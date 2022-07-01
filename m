From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: disable line-clearing with TERM=dumb
Date: Fri, 01 Jul 2022 18:37:43 +0000
Message-ID: <179027.c1172617217@nixpkgs.nixlore.dev>
In-Reply-To: <179027@nixpkgs.nixlore.dev>
References: <179027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179027#issuecomment-1172617217
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if we do patch ninja we should do it in a form that can be upstreamed

why?

> ```nix-build -E 'with import <nixpkgs> {}; pkgs.stdenv.mkDerivation { name = "x"; unpackPhase = "if [ -t 1 ]; then echo term; else echo pipe; fi; exit 1"; }'```
says `term`

and same with `[ -t 1 ] | cat` says `pipe`

feel free to post a better idea than `getenv("NIX_STORE")` ; )
