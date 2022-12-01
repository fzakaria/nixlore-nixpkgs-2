From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: fix on macOS
Date: Thu, 01 Dec 2022 03:40:56 +0000
Message-ID: <202754.c1333120515@nixpkgs.nixlore.dev>
In-Reply-To: <202754@nixpkgs.nixlore.dev>
References: <202754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202754#issuecomment-1333120515
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been testing this commit on `aarch64-darwin` and it seems to work well so far -- thanks for sharing it!
> 
> One tangential piece of feedback in the meantime (which IMO it's totally fine to address via a future PR if you'd rather keep this one narrowly scoped): I've noticed in casually poking around that there are some `sl` subcommands like `sl web` that have additional dependencies on things like `nodejs` and `github-cli` -- do you think these should be automatically provided to the sapling binaries to use, perhaps via `makeWrapper` (if not in some other way), so that things "just work" out of the box?

That's something I'd wrestled with when making the original derivation; these are optional dependencies and not strictly required for core `sl` functionality. If we make a function `fetchSapling` (like `fetchGit`) it would be nice to not be forced to pull in `node` and `gh`, so IMO adding these components would be better suited to a NixOS/nix-darwin/home-manager module.
