From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically updated nixos channel pins
Date: Tue, 07 Nov 2023 04:05:39 +0000
Message-ID: <252057.c1797717026@nixpkgs.nixlore.dev>
In-Reply-To: <252057@nixpkgs.nixlore.dev>
References: <252057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252057#issuecomment-1797717026
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A simple "is the PR's base commit too old" check easily accomplishes this.

I'm not convinced. The amount of time you set as "too old" also creates a trade-off between:
- How often people need to rebase active PRs
- How quickly new checks get enforced

If you set this to 1 week, it means that I'd have to rebase my WIP PR's every week to even get CI to run (even if nothing changed about the checks!). And it also means that for an entire week, people can still make new PR's that don't use the new checks. Both of these suck.

In comparison, if we use the latest base branch, we don't need to make that trade-off, we can have the best of both worlds.
