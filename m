From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically updated nixos channel pins
Date: Tue, 24 Oct 2023 00:15:11 +0000
Message-ID: <252057.c1776254413@nixpkgs.nixlore.dev>
In-Reply-To: <252057@nixpkgs.nixlore.dev>
References: <252057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252057#issuecomment-1776254413
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem with that is that CI is no longer deterministic!

Actually, recently I've noticed a very good reason for why CI shouldn't be deterministic in Nix: To merge things into _master_, CI should use the latest checks for master. If you use older checks, you risk breaking master once it's merged!

And indeed, this is also what GitHub's [`pull_request` workflow event](https://docs.github.com/en/actions/using-workflows/events-that-trigger-workflows#pull_request) also does by default: It checks out the merge commit between the _latest_ base branch commit and the PR head commit.

But still, you can still reasonably reproduce the CI result by looking at the CI logs, which will show you exactly what happened. It just won't be reproducible entirely in Nix.
