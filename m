From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mingw cross-compiler is broken when invoked outside of nix
Date: Sun, 26 May 2024 20:35:08 +0000
Message-ID: <144126.c2132388503@nixpkgs.nixlore.dev>
In-Reply-To: <144126@nixpkgs.nixlore.dev>
References: <144126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144126#issuecomment-2132388503
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cannot find -lmcfgthread

https://github.com/NixOS/nixpkgs/issues/156343 looks most relevant. TL;DR is: `nixpkgs` does not provide a working `cc` compiler outside `nix-shell` or build environment. `mingw32` is most visible not to work, but the rest of the compilers also lack vital parts (like library lookup paths and other environment provided by setup hooks) to be safely usable.
