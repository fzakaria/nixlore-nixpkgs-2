From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/rebase.yml: rebase for multiple branches
Date: Wed, 17 Feb 2021 23:44:10 +0000
Message-ID: <110843.c780927777@nixpkgs.nixlore.dev>
In-Reply-To: <110843@nixpkgs.nixlore.dev>
References: <110843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110843#issuecomment-780927777
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's disabled it to simplify the action as the merge-base and change base API commands aren't needed in that case.

The action is intended to cover the more complicated cases that also require additional steps: an API call or manually changing the base branch.

TBH I don't think it's worthwhile having support for the same branch as the action only works for committers and it's simple (and quicker) to rebase a branch on HEAD as it only needs `git` commands.
