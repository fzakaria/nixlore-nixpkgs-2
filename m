From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Policy change: pushing to protected branches is now blocked
Date: Mon, 14 Aug 2023 13:11:20 +0000
Message-ID: <249117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249117
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting this week, we[^1] are enabling branch protection on Nixpkgs to require pull requests for all commits to the `master` and `release-*` branches. This will prevent the almost 200 Nixpkgs committers from pushing directly to those branches, which already [almost never](https://github.com/tweag/rfcs/blob/no-direct-pushes/rfcs/0156-no-direct-pushes.md#direct-pushes-listing) happens anyways.

[^1]: @zimbatm will enable it, with support by @infinisil

Unless this causes major problems, we intend to keep this enabled permanently. Please use this issue to report any problems you encounter because of this.

## What branches are affected?

The `master` and `release-*` branches that are consumed by Hydra.

## What if I need to push?

Please contact the release managers as they will be added to the exception list.

In general, we expect that the PR workflow will be enough for the vast majority of cases.

## Background

This change was originally proposed almost 3 years ago with closed [RFC 79](https://github.com/NixOS/rfcs/pull/79) when direct pushes were way more frequent at [about 5%](https://github.com/NixOS/rfcs/pull/156#discussion_r1271478363). Very recently a new attempt was started with [RFC 156](https://github.com/NixOS/rfcs/pull/156), for which @infinisil computed that nowadays [only 0.05%](https://github.com/tweag/rfcs/blob/no-direct-pushes/rfcs/0156-no-direct-pushes.md#direct-pushes-listing) of commits are pushed directly. The RFC was struggling to get enough shepherds, when @zimbatm rightly [pointed out](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$2iwqtCYk2v02KqhELQulRdzQb20TuckPaKUIhk5myIU?via=nixos.org&via=matrix.org&via=nixos.dev) that such simple decisions shouldn't be blocked, following up with the proposal to just enable it and try it out.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249117
