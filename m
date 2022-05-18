From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfs-progs: doesn't cross compile to `armv6l-linux` (from `x86_64-linux`)
Date: Wed, 18 May 2022 00:03:42 +0000
Message-ID: <168861.c1129431753@nixpkgs.nixlore.dev>
In-Reply-To: <168861@nixpkgs.nixlore.dev>
References: <168861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168861#issuecomment-1129431753
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was caused by setuptools 60, which now uses bundled distutils. All Python packages with extension modules fail to cross-compile currently, but this will be fixed by #173435.

I also noticed that the libbtrfsutil Python bindings are never actually installed, so I also created #173436.
