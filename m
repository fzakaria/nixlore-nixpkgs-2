From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua5_1, luajit and original luajit behave differently
Date: Sun, 04 Sep 2022 16:37:32 +0000
Message-ID: <189689.c1236376176@nixpkgs.nixlore.dev>
In-Reply-To: <189689@nixpkgs.nixlore.dev>
References: <189689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189689#issuecomment-1236376176
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lua ecosystem needs some love see:
- https://github.com/NixOS/nixpkgs/pull/177556
- https://github.com/NixOS/nixpkgs/issues/169229
- https://github.com/NixOS/nixpkgs/issues/56398

The incentive for patching the interpreter is to increase purity and avoid loading inadvertendly stuff from /usr/local/share/. We could always wrap but someone using ";;" (i.e. "add default") in its LUA_PATH could inadvertendly break stuff.
What could be interesting is to add your test cases to https://github.com/NixOS/nixpkgs/pull/177556 . 

you can use `lua.withPackages(p: [ p.cqueues ]);` to create a lua with the packages you need.
