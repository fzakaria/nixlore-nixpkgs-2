From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivy: 0.36.0 -> 0.36.1
Date: Mon, 09 Jan 2023 19:40:43 +0000
Message-ID: <209730.c1376183571@nixpkgs.nixlore.dev>
In-Reply-To: <209730@nixpkgs.nixlore.dev>
References: <209730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209730#issuecomment-1376183571
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it does have an `/etc/protocols`.

It looks like the difference is: the Linux sandbox has a very limited `/etc` without `/etc/protocols` causing `ENOENT`, while macOS can't chroot and instead limits access causing `EPERM`. The code only handles `ENOENT`: https://gitlab.com/cznic/libc/-/blob/bc4740f8667d1763148074e63f2e6f2e02a03daa/honnef.co/go/netdb/netdb.go#L699

There's a special flag `__darwinAllowLocalNetworking` that opens up the sandbox a bit, but not `/etc/protocols`. Maybe we can PR Nix to expand it, see if that fixes it.

For now, I guess we just have to disable the tests on Darwin? It's going to be a while before we can depend on a change in Nix.
