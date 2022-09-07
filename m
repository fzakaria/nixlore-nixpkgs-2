From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: fix cross compilation
Date: Wed, 07 Sep 2022 23:18:05 +0000
Message-ID: <190174.c1240011251@nixpkgs.nixlore.dev>
In-Reply-To: <190174@nixpkgs.nixlore.dev>
References: <190174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190174#issuecomment-1240011251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must have messed something up while testing since cross compiling has a really hard time finding standard headers:
```
vte-aarch64-unknown-linux-gnu> In file included from ../src/utf8.cc:26:
vte-aarch64-unknown-linux-gnu> ../src/utf8.hh:28:10: fatal error: 'cstdint' file not found
vte-aarch64-unknown-linux-gnu> #include <cstdint>
vte-aarch64-unknown-linux-gnu>          ^~~~~~~~~
vte-aarch64-unknown-linux-gnu> 1 error generated.
vte-aarch64-unknown-linux-gnu> [107/210] Compiling C++ object src/test-pastify.p/pastify.cc.o
vte-aarch64-unknown-linux-gnu> FAILED: src/test-pastify.p/pastify.cc.o
```
