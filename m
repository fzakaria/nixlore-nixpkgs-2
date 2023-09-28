From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Occasional `pkgs/by-name` checkout failure
Date: Thu, 28 Sep 2023 01:45:22 +0000
Message-ID: <256756.c1738323388@nixpkgs.nixlore.dev>
In-Reply-To: <256756@nixpkgs.nixlore.dev>
References: <256756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256756#issuecomment-1738323388
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another case here: https://github.com/NixOS/nixpkgs/actions/runs/6321982259/job/17166813954, and indeed it's due to a merge conflict, the PR (https://github.com/NixOS/nixpkgs/pull/257561) even got the merge conflict label assigned.

Turns out the manual merging idea is pretty tricky, because to merge two commits, git needs a common ancestor, but Git doesn't have that without fetching the Git history, and GitHub doesn't have an API endpoint for getting that either.

Maybe the best approach here is to have a step before the checkout which just resolves the merge ref using
```
$ git ls-remote https://github.com/nixos/nixpkgs refs/pull/257709/merge
953fe4fffc716776fa6f163a929e689b8462f110	refs/pull/257709/merge
```

And fails with a better error if it can't be resolved.

(If it can be resolved, that resolved SHA should get used in following steps to avoid a potential race condition).
