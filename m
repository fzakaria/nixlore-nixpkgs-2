From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hardening flags: add `FORTIFY_SOURCE=3` support
Date: Mon, 20 Feb 2023 21:59:48 +0000
Message-ID: <212498.c1437596218@nixpkgs.nixlore.dev>
In-Reply-To: <212498@nixpkgs.nixlore.dev>
References: <212498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212498#issuecomment-1437596218
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally bisected it down to 0eedcfc3f4570ae3df43116d5d1e3f586fc36f7d `Merge pull request #212498 from risicle/ris-fortify3`. Which is (AFAIU) a merge commit. `git show -m` shows that this merge commit switches from `gcc-11` to `gcc-12`.

That explains at least the warning change. I'll work on a natural fix.
