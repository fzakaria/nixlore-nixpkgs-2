From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_15: fix build!=(host==target) cross compilation
Date: Mon, 17 Apr 2023 14:16:39 +0000
Message-ID: <226551.c1511445170@nixpkgs.nixlore.dev>
In-Reply-To: <226551@nixpkgs.nixlore.dev>
References: <226551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226551#issuecomment-1511445170
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius maybe we should merge #222894 first, so we don't forget to add the missing program once it's bumped? Is it waiting for anything?

I believe #222894 is ready; I think we just needed to confirm that the ofborg failures on that PR are spurious.

Not sure I follow re: the missing program; IIUC this PR updates `llvmPackages_git` to copy all the host tools that are in LLVM 15. If we merge this PR before #222894 `llvmPackages_git.llvm` will be broken for a bit (and not just under cross) but if this PR is targeting staging I think it's fine? (so long as we merge #222894 before the next staging cycle finishes)
