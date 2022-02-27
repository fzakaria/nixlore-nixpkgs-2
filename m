From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] expat: add some reverse dependencies to passthru.tests
Date: Sun, 27 Feb 2022 18:00:30 +0000
Message-ID: <162105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162105
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Packages that have a large reverse dependency set are hard to test because a full rebuild is infeasible. But on the other hand, it's tricky for reviewers to remember which reverse dependencies of a particular package are particularly important to ensure are working or are known to be particularly sensitive to changes in the depended package.

Therefore it makes sense to add a small selection of such packages to `passthru.tests`. Done here for `expat`. Here I've tried to learn from the expat 2.4.5 issues that bindings packages tend to either:

 - include tests of their own which exercise expected library functionality
 - be particularly sensitive to changes
 - be heavily depended upon

so it seems to me they make good candidates for passthru tests.

If you liked this PR, you may also like these in a similar vein:
 - #160057
 - #159900
 - #159637

---
GitHub: https://github.com/NixOS/nixpkgs/pull/162105
base-commit: becdf2da400c8f8a6823d76b6dead3e8f9ada9eb
