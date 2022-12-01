From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: fix on macOS
Date: Thu, 01 Dec 2022 03:16:36 +0000
Message-ID: <202754.c1333108003@nixpkgs.nixlore.dev>
In-Reply-To: <202754@nixpkgs.nixlore.dev>
References: <202754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202754#issuecomment-1333108003
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing this commit on `aarch64-darwin` and it seems to work well so far -- thanks for sharing it!

One tangential piece of feedback in the meantime (which IMO it's totally fine to address via a future PR if you'd rather keep this one narrowly scoped): I've noticed in casually poking around that there are some `sl` subcommands like `sl web` that have additional dependencies on things like `nodejs` and `github-cli` -- do you think these should be automatically provided to the sapling binaries to use, perhaps via `makeWrapper` (if not in some other way), so that things "just work" out of the box?
