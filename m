From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gforth: fix cross-compilation
Date: Mon, 14 Jun 2021 20:28:52 +0000
Message-ID: <104778.c860970741@nixpkgs.nixlore.dev>
In-Reply-To: <104778@nixpkgs.nixlore.dev>
References: <104778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104778#issuecomment-860970741
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For armv7l it seems the result is different.

I did do this to ensure that gforth is picked up from the path:

```patch
+  makeFlags = lib.optionals crossCompiling [
+    "ENGINE=${buildPackages.gforth}/bin/gforth"
+  ];
```

Still fails though :(

```
gforth-armv7l-unknown-linux-gnueabihf> ./preforth -p ".:~+:." -e 's" mach16b.fs"' ./kernel/main.fs -e "save-cross kernl16b.fi- /nix/store/l3xniapazd836zwbbyssb554wp697gzb-gforth-armv7l-unknown-linux-gnueabihf-0.7.3/bin/gforth-0.7.3 bye"
gforth-armv7l-unknown-linux-gnueabihf> ./engine/gforth-ll: line 1: syntax error: unexpected word (expecting ")")
```
