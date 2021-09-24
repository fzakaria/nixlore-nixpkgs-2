From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigtool: 0.1.0 -> 0.1.2
Date: Fri, 24 Sep 2021 09:33:44 +0000
Message-ID: <139272.c926487267@nixpkgs.nixlore.dev>
In-Reply-To: <139272@nixpkgs.nixlore.dev>
References: <139272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139272#issuecomment-926487267
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a combination of two bugs.

The first, is that the bootstrap tools contain x86_64 for `sh`, which must be coming from from `stdenv.shell`. Unfortunately this is also part of the current bootstrap tools. Either the aarch64-darwin builders have rosetta installed, or there's an impurity which means this shell isn't used.
```
❯ curl -sL http://tarballs.nixos.org/stdenv-darwin/aarch64/20acd4c4f14040485f40e55c0a76c186aa8ca4f3/sh | file -
/dev/stdin: Mach-O 64-bit x86_64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|PIE>
```
The second was a bug in the cpu subtype handling from https://github.com/thefloweringash/sigtool/pull/6. There seems to be some metadata in the top byte that must not be passed to codesign_allocate. Fixed in `v0.1.2`.
