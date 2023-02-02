From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't discard string context from ContentAddressed derivations
Date: Thu, 02 Feb 2023 09:52:13 +0000
Message-ID: <214044.c1413447043@nixpkgs.nixlore.dev>
In-Reply-To: <214044@nixpkgs.nixlore.dev>
References: <214044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214044#issuecomment-1413447043
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather just (or “in addition” for the time being) make the check [here](https://github.com/NixOS/nix/blob/119ba50eb840d812d7175cdc105d9e38dabb5773/src/libstore/build/local-derivation-goal.cc#L2838-L2843) a bit more lenient and also allow CA-derivations placeholders (and possibly discard them) since we can't resolve them to store paths in the general case.

> I guess that this should be an extra motivation to fix the underlying bug in nix, as it could bite us again if CA derivations would become more widely used.

I'm not sure that would change much here unfortunately since that bug is just Nix being overzealous in checking that the references mentioned are valid. If anything it's actually nice that being a library-side thing we can easily work around it
