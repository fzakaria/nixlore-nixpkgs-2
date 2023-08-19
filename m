From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cling: tidy/simplify + add experimental libc++ support
Date: Sat, 19 Aug 2023 01:14:13 +0000
Message-ID: <247253.c1684631124@nixpkgs.nixlore.dev>
In-Reply-To: <247253@nixpkgs.nixlore.dev>
References: <247253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247253#issuecomment-1684631124
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There wasn't a problem with GCC as far as I'm aware, but it was confusing to mix two compiler toolchains. Especially when trying to debug linking errors and wondering where a given symbol is from.

The main motivation though is to pin down the makeWrapper flags here so we can get rid of the weird autodetection logic we had before. That logic was weird and actually defeated the purpose of exposing the `flags`, since it was separate from them but also needed at runtime. This issue came up when packaging `xeus-cling`.
