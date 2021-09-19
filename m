From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sun, 19 Sep 2021 09:02:38 +0000
Message-ID: <130441.c922440230@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922440230
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nomeata For the background:

> Not sure why integer-simple worked at some point in the past, but not after your improvements.

The reason why it worked was pure luck (as far as I can tell): In the past the `ghc865-binary` bindist bootstrap compiler was linked against `glibc` and then nixpkgs patched it to run with `musl`; its `ldd` showed it linked against 2 different libcs at the same time, and they have no binary compatibility. I think it only worked because the `struct` layout of the libc parts that GHC uses were coincidentally the same. As soon as a newer version of musl slightly changed something, we got the segfault you reported on #118731.

In my commit https://github.com/NixOS/nixpkgs/pull/129289/commits/da1cf8cb90c6675356106905422bbbe767261e9b I deleted the no-longer-working `glibc`+`musl` binary patching hack, and instead used upstream GHC's musl-only bindist (no `glibc` involved) for all musl-related builds.

But that one nobody had made work with `integer-simple` yet, and I hadn't had time to figure out a solution in https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-881323743.
