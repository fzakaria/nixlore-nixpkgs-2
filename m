From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Sun, 25 Jun 2023 21:12:38 +0000
Message-ID: <239198.c1606262662@nixpkgs.nixlore.dev>
In-Reply-To: <239198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#issuecomment-1606262662
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will break the integrity check, no?

I haven't thought of that, but my Nextcloud (with this PR) doesn't complain in any way. Probably because we just add new files alongside the unmodified files.

> > Most of this can be attributed to zopfli
> 
> Please elaborate why we also create zopfli artifacts in addition to gzip and brotli.

[Zopfli](https://github.com/google/zopfli) is not another algorithm, but a special compressor for gzip trading high computational resources for a slightly better compression ratio.
I checked again for some numbers:

|  | file size | compression time |
| - | - | - |
| gzip | 77.5M | 56s |
| zopfli | 76.0M | 9min 39s |
| _brotli_ (for comparison) | 68.6M | 2min 55s |

While this seems like a bad tradeoff at first, it might be worthwile for resources being transferred millions of times. Zopfli is useful the earlier in the deployment chain it's applied, so ideal for nixpkgs.

> I'd strongly prefer to have the compression artifacts moved to another output (i.e. to make this opt-in).

That would indeed be preferable. I updated the PR accordingly.
To me it's just unclear how we integrate that with the Nextcloud service. Should we add _another_ option, and then using `symlinkJoin` to create a combined document root? Should I add this to another PR?
This is my first time working with multiple outputs, bear with me.
