From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Fri, 03 Mar 2023 18:58:02 +0000
Message-ID: <217585.c1453972316@nixpkgs.nixlore.dev>
In-Reply-To: <217585@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#issuecomment-1453972316
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a very good question!

It's a challenge to update commonly used libraries even with minor breakages.

Major breakages are especially hard and would require some porting effort. In any case we would need at least:
- a PR with the package update attempt
- a few build failure examples (logs) collected there
- a few build fixes queued for the PR

Perfect fixes would work for both old and new `tbb` versions and would go upstream first. Picking fixes from other downstreams should be reasonable as well.

To offload some work from doing all the fixes myself I usually do:
- post a topic on https://discourse.nixos.org/ with details on how breakages usually look like and how to fix it (sometimes upstreams already provide similar guides)
- file bug reports to upstreams with some hints how to do porting to the new version
- (once fixed most known breakages) request a hydra jobset against your OR to collect all the `nixpkgs` failures

Sometimes it works, sometimes it does not :)

A few past examples:
- https://github.com/NixOS/nixpkgs/pull/110571
- https://github.com/NixOS/nixpkgs/pull/146685
