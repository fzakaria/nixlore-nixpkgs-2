From: "soareschen" <soareschen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskell: Fix with-packages-wrapper MacOS linker hack for GHC 8.8
Date: Fri, 29 May 2020 09:47:32 +0000
Message-ID: <89156.c635881994@nixpkgs.nixlore.dev>
In-Reply-To: <89156@nixpkgs.nixlore.dev>
References: <89156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89156#issuecomment-635881994
X-GitHub-Login: soareschen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout yes I think this fixes the same issue as #78738 (didn't know about it) but in Nix shells.

> It seems like this is similar to #78738, but I don't understand why this PR is so much simpler than #78738.

This is probably because I gone around Stack Overflow trying to do multi-line pattern matching in `grep` and `awk`, which are not that straightforward. Either way I think both approaches are pretty ugly hacks, and we should instead write proper scripts to parse the package conf file. The code should also be deduplicated from `with-packages-wrapper.nix` and `generic-builder.nix` so that we do not miss updating one but not the other the next time round.
