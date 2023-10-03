From: "q2ven" <q2ven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 6.4 -> 6.5
Date: Tue, 03 Oct 2023 08:10:36 +0000
Message-ID: <252587.c1744427473@nixpkgs.nixlore.dev>
In-Reply-To: <252587@nixpkgs.nixlore.dev>
References: <252587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252587#issuecomment-1744427473
X-GitHub-Login: q2ven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting!

The commit added a union-ed flex array just for working around fortified memcpy() check.  It does not intend to introduce any regression.

Actually my initial attempt did not touch the struct and fixed the problematic code itself, but a maintainer suggested the current way which causes an error for struct having sockaddr_ll in the middle.
https://lore.kernel.org/netdev/20230720004410.87588-3-kuniyu@amazon.com/

I’ll fix it at the kernel side.

Thank you again!
