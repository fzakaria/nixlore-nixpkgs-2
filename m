From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Peertube package (opening for collaboration+help)
Date: Fri, 10 Sep 2021 06:38:24 +0000
Message-ID: <137220.c916668138@nixpkgs.nixlore.dev>
In-Reply-To: <137220@nixpkgs.nixlore.dev>
References: <137220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137220#issuecomment-916668138
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an idea of how not to fetch the lock files and package.json to nixpkgs. We would still need to commid the yarn.nix, but at least we can divide the size by 2.

the idea is as follows.
- make a PR upstream with the updates to the package.json and yarn.lock files that you require
- use fetchpatch to get the patch resulting from the PR.

This would have 2 advantages.
- let upstream know what changes need to be made to their package.json and lock (they can accept or refuse, but at least they know)
- we don't need to commit the patched files, we can just get the source, and patch it with the patch from the PR.

Let me know what you think.
