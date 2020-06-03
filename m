From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgme: Don't reference gcc-unwrapped
Date: Wed, 03 Jun 2020 15:17:36 +0000
Message-ID: <89324.c638265404@nixpkgs.nixlore.dev>
In-Reply-To: <89324@nixpkgs.nixlore.dev>
References: <89324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89324#issuecomment-638265404
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to change the target to staging, I'd suggest rebasing to avoid the many-commits problem (this won't always work neatly, depending on the divergence between master and staging):
`git fetch origin && git rebase --onto $(git merge-base origin/staging origin/master) origin/master`. That said, I think under 500 rebuilds is still fine for master.
