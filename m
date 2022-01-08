From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCargoTarball: make it work with sandbox
Date: Sat, 08 Jan 2022 20:26:13 +0000
Message-ID: <154030.r847193080@nixpkgs.nixlore.dev>
In-Reply-To: <154030@nixpkgs.nixlore.dev>
References: <154030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154030#pullrequestreview-847193080
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Interesting, thanks for the thorough investigation!  

I'm surprised at the comment though, since Hydra and most NixOS users like myself are currently building things fine with sandboxing enabled.  Are you on Darwin by any chance?

Change seems perfectly fine to merge as far as I'm concerned, but it's possible there's a deeper fix if `gzip` should be patched to call out to `#!/usr/bin/env sh` instead of `#!/bin/sh` (not sure).  Generally I'd expect the `sh` to work in the sandboxes, since it's in the stdenv, so I wonder if it's a specific /bin/sh as bash assumption that's breaking your use.

Reviewed-by: bhipple <bhipple@users.noreply.github.com>
