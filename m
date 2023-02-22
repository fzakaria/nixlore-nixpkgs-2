From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc/common: add disableGdbPlugin option
Date: Wed, 22 Feb 2023 06:47:53 +0000
Message-ID: <216237.c1439517069@nixpkgs.nixlore.dev>
In-Reply-To: <216237@nixpkgs.nixlore.dev>
References: <216237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216237#issuecomment-1439517069
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squashed, with a more detailed commmit message explaining the motivation.

This raises the question of whether or not the behavior which causes us to need `--disable-libcc1` is a bug that should be fixed upstream.  I'm leaning pretty strongly towards "no".  The "bootstrap-files reference leak phenomenon" is something that is pretty nixpkgs-specific; it's likely that upstream's reaction would be "NOTABUG" since this kind of thing doesn't matter to FHS distributions (or almost anything besides nixpkgs and guix).

Also, since libcc1 is considered unmaintained there would have to be a decision about whether the benefit of a fix upstream is worth the risk of breaking things that nobody is particularly motivated to fix.
