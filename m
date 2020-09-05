From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Sat, 05 Sep 2020 17:59:51 +0000
Message-ID: <96005.c687642554@nixpkgs.nixlore.dev>
In-Reply-To: <96005@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#issuecomment-687642554
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Yes, its somewhat unfortunate that we don't have a canonical way to get the binary contained in a package.

That's ill-defined, many packages (including the ones here) have multiple binaries. `gzip` for instance has _lots_ of other tools, some convenience "aliases" (like `gunzip` = `gzip -d`, `zcat` = `gzip -dc`), others scripts that wrap gzip for convenience like `zgrep` and `zless`. Representing all these tools and their uses in nix is a _massive_ bike shed (should this apply to "compressors" specifically? What about packages containing multiple compressors like `xz`, which has both `xz` and `lzma`, where `xz` can also behave like `lzma`? …) we really don't need to paint in this PR IMHO :D

> `{ packageName = "..."; binaryName = "..."; }`

I think I prefer the versatility of the function, which can do whatever it want in the end, rather than being forced into the scheme of `${package}/bin/${binary}` — what if a custom compressor from outside nixpkgs is used, or the desired package isn't at the top level of nixpkgs, or the compressor package has a nonstandard layout? (in decreasing order of likelihood :D )

I'll take a shot at implementing this (allowing both predefined compressors and a custom "escape hatch" function), as well as "merging" in the more sensible argument handling) in my PR sometime in the next few days, unless you have any objections/better ideas?
