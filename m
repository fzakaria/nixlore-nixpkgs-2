From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/check-by-name: Better error when base branch also fails
Date: Wed, 27 Sep 2023 23:25:44 +0000
Message-ID: <257735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257735
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Previously, even if the check also failed on the base branch, it would look like the PR introduced the failure (though I don't think this even happened).

We can have a better error message for such cases by also running the tool on the base branch, which is achievable with little extra effort.

However the main motivation really is that this paves the road towards https://github.com/NixOS/nixpkgs/issues/256788.

Note that due to using [`pull_request_target`](https://docs.github.com/en/actions/using-workflows/events-that-trigger-workflows#pull_request_target) instead of [`pull_request`](https://docs.github.com/en/actions/using-workflows/events-that-trigger-workflows#pull_request), this PR itself [does not trigger the new workflow](https://docs.github.com/en/actions/using-workflows/triggering-a-workflow#about-workflow-triggers).

## Things done
- [x] Tested all configurations of failing/succeeding base/PR:
  - [x] https://github.com/tweag/nixpkgs/pull/70
  - [x] https://github.com/tweag/nixpkgs/pull/69
  - [x] https://github.com/tweag/nixpkgs/pull/72
  - [x] https://github.com/tweag/nixpkgs/pull/71
- [x] Verified that the CI check is not significantly slower

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257735
base-commit: 15de3b878a1fab784ddeae4c33cbc56381748505
