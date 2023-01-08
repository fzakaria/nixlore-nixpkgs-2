From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow use ld-nix.so.conf
Date: Sun, 08 Jan 2023 21:42:52 +0000
Message-ID: <209753.c1374934234@nixpkgs.nixlore.dev>
In-Reply-To: <209753@nixpkgs.nixlore.dev>
References: <209753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209753#issuecomment-1374934234
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

System-wide plugins are very hard in `NixOS`. I'm not sure if `nixpkgs` even has a good example of those. One could say they should be infeasible by construction (a bit like global variables in haskell).

If we were to take your approach as is we would want to key path similar to `/etc/ld-nix.so.conf` off from `glibc` version instance. For example every program that is built against `/nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224` would need to know to read the config from something like `/etc/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/ld-nix.so.conf` (or even `/run/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224-ld-nix.so.conf` without ever deleting entries there). No idea if it's easy to populate such directories later.

It will still have corner cases, like missing entries when you run non-active glibc. But it's arguably not as bad as loading incompatible libraries.

Would be nice to have an agreed design in this space. Your use case is a great example where it's badly needed.
