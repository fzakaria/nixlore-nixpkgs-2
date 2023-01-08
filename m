From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow use ld-nix.so.conf
Date: Sun, 08 Jan 2023 21:16:47 +0000
Message-ID: <209753.c1374929312@nixpkgs.nixlore.dev>
In-Reply-To: <209753@nixpkgs.nixlore.dev>
References: <209753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209753#issuecomment-1374929312
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NixOS` allows presence of multiple `glibc` versions at the same time by running programs right out of store.

Writing library paths into `/etc/ld-nix.so.conf` will likely refer specific `libc.so` (and what not) via `RUNPATH` that does not match environment programs were built. Typical example is a:

- build system against nixpkgs.v1, glibc.v1, libs.v1, populate `/etc/ld-nix.so.conf`
- check out nixpkgs.v2 and start a program from there, glibc.v2, libs.v2, worst case it's not compatible with nixpkgs.v1 from previous step

Other nixpkgs mechanisms plagued by this are `GIO_EXTRA_MODULES`, QT plugins and opengl escape hatch via `/run/opengl-driver`. They all have this annoying property.

That usually causes libc load load failures of sorts with missing symbol errors (good, easy to diagnose). Worst case you get SIGSEGVs for simently broken ABI (bad, hard to debug). Things are a lot worse when programs load libraries a while after they start. Don't know if anything tries to load NSS as soon as possible at start. I would guess no, it's lazy. Otherwise every program in system would pay the cost of NSS.

Would anything prevent `/etc/ld-nix.so.conf` from being plagued by this scenario?
