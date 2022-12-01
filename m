From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: mark packages that never built ok broken
Date: Thu, 01 Dec 2022 21:16:59 +0000
Message-ID: <203997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203997
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is the first result of work I'm doing towards the goal explained in https://github.com/NixOS/nixpkgs/issues/185049.

This seemed like the safest set to start with, since these never worked to begin with.

I can see some packages that might not have been marked with the right platforms (when they were added to nixpkgs), but I wanted to start with this and also show that those things can be caught with this tool.

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I'm currently running `maintainers/scripts/rebuild-amount.sh` to see how much rebuilds this will cause, which hopefully will give some insight in which packages are removed (ofborg should help with that too, I guess).

Consider this a bit of an RFC as well. For packages that have not been broken forever, I still want to add some extra info in the commit message, but I wasn't sure how useful that'd be here. If you think it would really be useful to add here I could see what I can do, but I think this should be good enough for these types of packages.

Use the following links to check the build list of the packages:
- (for aarch64-darwin) https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/bazel_3.aarch64-darwin
- (for the other 3 platforms) https://hydra.nixos.org/job/nixpkgs/trunk/libstdcxx5.aarch64-linux

Fill in the attr and platform as you see fit in the above links.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203997
base-commit: fb83ee7d26bee200b2bd6b69df390c57dee4b6af
