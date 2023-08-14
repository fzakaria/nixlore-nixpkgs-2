From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Mon, 14 Aug 2023 11:17:34 +0000
Message-ID: <235230.c1677135506@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#issuecomment-1677135506
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you meant to say "$cpu-$vendor-none-elf is now accepted by GNU config"

Oops, yes I did.

I didn't like the changes to our parser to add more succeeding special cases. I don't like `$cpu-none-elf`. I am fine making it fail to parse rather than parse in a different way, however.

> This is impractical: all of the "Nix doubles" are non-normalized. As long as Nix uses doubles, we have to normalize them, so we're sensitive to how they are normalized.

I meant from the `config` field. For the `system` field GNU config and us already agree, right?

The general principle for me is that it is fine for either us or GNU config to reject something the other accepts, but they shouldn't both accept something and normalize it in a different way.
