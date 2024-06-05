From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Wed, 05 Jun 2024 15:47:16 +0000
Message-ID: <177272.c2150398883@nixpkgs.nixlore.dev>
In-Reply-To: <177272@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#issuecomment-2150398883
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like I'm unintentionally blocking this from progressing. I'm just taking another look, and unless I'm just missing it, the PR changes itself really aren't bad. What I think needs to be done before merging:
- Very important: Have decent tests, there's currently none. Somewhere in [`pkgs/test`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test/default.nix) would fit.
- Double-Check that this PR actually implements [the RFC](https://github.com/NixOS/rfcs/blob/master/rfcs/0127-issues-warnings.md) correctly.
- Try to make reasonably sure that CI (ofborg and Hydra) doesn't break. Can still be reverted if it does end up breaking CI

I'd also really like for somebody to think about how we could clean up `check-meta.nix` over time, because while this RFC introduces a more consistent mechanism, the old mechanism is also still there for now. I think that's what I was thinking of in the [previous comment](https://github.com/NixOS/rfcs/blob/master/rfcs/0127-issues-warnings.md).

Unfortunately I'm pretty spread out with my availability, so I don't have time to do this myself, I'll dismiss my review and don't intend to interfere with this anymore.
