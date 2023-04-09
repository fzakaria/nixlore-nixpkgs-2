From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: put each version in a separate file
Date: Sun, 09 Apr 2023 16:35:40 +0000
Message-ID: <211172.c1501166340@nixpkgs.nixlore.dev>
In-Reply-To: <211172@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172#issuecomment-1501166340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because you're rebasing against the slow-moving `22.11` instead of `master`. You haven't had any problems because you're rebasing against an incredibly slowly-moving branch. You also haven't yet tried to rebase upon [1723477](https://github.com/NixOS/nixpkgs/commit/172347745ffb457e47cf5386f2ae3ff6678c2b02) which is the one that causes all the pain:

I am doing the same with nixos-unstable and also run into very little problems.

> I "live at head" and run origin/master so I can eat our own dogfood.

Feel free to do that but I would highly recommended against directly tracking master and instead suggest to anyone to use nixos-unstable.

> The reason for this is so that people who want the old versions back can git revert the last commit (and carry that revert forward in their local tree). So it is really valuable to have that change isolated as a single commit -- it makes it straightforward for people to re-enable the no-longer-supported versions.

This will probably only ever be useful for a handful of people while way more people need to live with the messy history and wrap their head around the back and forth in the history.

A PR that first introduces code that is later deleted in the same PR has a messy history. We should avoid that if it is easily possible which it is here. You can do whatever change you like on your fork but we should keep the history try to keep the history clean especially if it is easily done.
