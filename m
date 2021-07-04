From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_12: fix cross
Date: Sun, 04 Jul 2021 21:42:51 +0000
Message-ID: <128888.c873667925@nixpkgs.nixlore.dev>
In-Reply-To: <128888@nixpkgs.nixlore.dev>
References: <128888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128888#issuecomment-873667925
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said in the PR body

> I wouldn't feel confident trying to upstream my LLVM patch when even after the patch we still need weird hacks like this

It's worth adding that when I tried cross-compiling LLVM in a "normal" environment (Debian), I didn't encounter this problem (but I don't know much about cross-compiling outside of Nix so it may just have been that I was doing it wrong).

So with those things in mind, I think the LLVM patch should be upstreamed, but I think we should solve our own problems first (why doesn't `depsBuildBuild = [ ncurses ]` work?), to make sure any patch we do end up sending is actually addressing the root cause of the problem.
