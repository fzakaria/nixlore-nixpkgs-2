From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add note about how to commit new maintainers-list.nix entry
Date: Wed, 09 Aug 2023 17:59:57 +0000
Message-ID: <248013.c1671894908@nixpkgs.nixlore.dev>
In-Reply-To: <248013@nixpkgs.nixlore.dev>
References: <248013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248013#issuecomment-1671894908
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2. Related: I wonder whether it should be explicit about submitting it as a separate commit. I think it makes sense and I see many reviewers request this, but on the other hand most committers/the GitHub default end up creating a merge commit, thus hiding said commit?

I think it should be. Also, merge commits don't hide other commits if what you mean by "hide" is something that implies that they somehow aren't in the branch. A merge commit adds a new commit with two parent commits (the latest commit of each branch) that resolves any conflicts. Both parent commits are included in the receiving branch. You might think that merge commits hide other commits since the dates of those commits don't change and the merge commit diff shows the same changes. A merge commit can occur any amount of time after its parents, which can result in a large distance between them. With the velocity of Nixpkgs, that usually means the merge commit and one of the parents have quite a few commits between them. Here's an example: https://github.com/NixOS/nixpkgs/commit/195975b1387b69ac5566338819298d7abc595ac3 merges  https://github.com/NixOS/nixpkgs/commit/abc3cc0ac6f44ebbd997464c2e1460c9001d7743 into master on https://github.com/NixOS/nixpkgs/commit/e04428a3a8e4e672314011c07d56c18b62e34e89.
Right now there are 22 commits on master in the time between https://github.com/NixOS/nixpkgs/commit/195975b1387b69ac5566338819298d7abc595ac3 and https://github.com/NixOS/nixpkgs/commit/abc3cc0ac6f44ebbd997464c2e1460c9001d7743.

If you want to see an example of a merge commit for a PR with an additional `maintainers:` commit, you could explore the parents of https://github.com/NixOS/nixpkgs/commit/36ea4a4b6ab950c3ea1ea9d7fe036f35bd85d2cb.
