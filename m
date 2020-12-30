From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next (with gcc 10, binutils 2.34 and autoconf 2.70)
Date: Wed, 30 Dec 2020 15:13:51 +0000
Message-ID: <107783.c752656329@nixpkgs.nixlore.dev>
In-Reply-To: <107783@nixpkgs.nixlore.dev>
References: <107783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107783#issuecomment-752656329
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think our darwin really needs a new mesa, as we want the drivers (and libGL*) from the OS anyway. So perhaps we can split darwin to use an older version or something... I think it's mainly headers that we want.

Right, that, or reverting the patch that is causing trouble on darwin.

There is however now a Mesa PR disabling this code path for darwin https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/8269/diffs?commit_id=f4403f70fe5bf2ec41af5546122f0d78caffa984. @r-burns seeing you're involved in testing this PR, could you open a PR that fetches this patch and test it?

---

Then there is aarch64. I think that if there is no solution for aarch64 by the weekend we need to revert the gcc/binutils change. On the other hand, the best way to get attention to an issue is to break master :)
