From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: put each version in a separate file
Date: Tue, 28 Mar 2023 22:56:32 +0000
Message-ID: <211172.c1487707928@nixpkgs.nixlore.dev>
In-Reply-To: <211172@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172#issuecomment-1487707928
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am doing that myself here https://github.com/supersandro2000/nixpkgs/tree/nixos-22.11 with 120 commits on top of stable and rebasing it usually twice or more a week and do not have such problems.

> So from my perspective this change is not necessary.

Because you're rebasing against the slow-moving `22.11` instead of `master`.   You haven't had any problems because you're rebasing against an incredibly slowly-moving branch.  You also haven't yet tried to rebase upon 172347745ffb457e47cf5386f2ae3ff6678c2b02 which is the one that causes all the pain:

```
$ git merge-base origin/master 756797b47fe316b6795103fc2065e60ef700ecbf
550e897a481b769bda516e4543166796fb455b7d
```

I "live at head" and run `origin/master` so I can eat our own dogfood.

I know that not everybody can do this, but if nobody did it we wouldn't find out about most bugs until ZHF.  I also build everything myself (`--trusted-public-keys ""`) which is the same situation: painful for me, but I catch things (like broken FODs) that nobody else does.
