From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] poke: 2.3 -> 2.4
Date: Tue, 26 Jul 2022 14:57:50 +0000
Message-ID: <182937.c1195595009@nixpkgs.nixlore.dev>
In-Reply-To: <182937@nixpkgs.nixlore.dev>
References: <182937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182937#issuecomment-1195595009
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed a couple of issues I pushed some fixes for:
- `share/vim` was being installed to `$lib` so I updated this to move it to `$out`
- Fixed `guiSupport` (it still doesn't look like it's ready to be enabled by default)
- Fixed cross-compiliation (verified with `nix build .#pkgsCross.aarch64-multiplatform.poke`)
- Marked aarch64-darwin as a bad platform (the jitter submodule fails to compile on it)

Does this still look ok to you @viraptor?
