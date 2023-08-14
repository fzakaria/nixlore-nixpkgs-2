From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Mon, 14 Aug 2023 08:05:04 +0000
Message-ID: <235230.c1676872939@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#issuecomment-1676872939
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Per [#165836 (comment)](https://github.com/NixOS/nixpkgs/issues/165836#issuecomment-1665956086) the `$cpu-$vendor-none-elf` is now gone in GNU config.

I think you meant to say "`$cpu-$vendor-none-elf` is **now accepted by** GNU config" -- along with `$cpu-none-elf`, which it always accepted.

Meanwhile, this PR has quite some time ago fixed our parser so that *it too* accepts both forms.  So there's no need to change the triples -- the ones we've been using are now accepted by both our parser *and* GNU config.

> Also long as Nixpkgs only sends GNU config ones that we've normalized (according to our rules), then the above should be sufficient.

This is impractical: all of the "Nix doubles" are non-normalized.  As long as Nix uses doubles, we have to normalize them, so we're sensitive to *how* they are normalized.
