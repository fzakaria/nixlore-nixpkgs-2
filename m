From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/flakehub-push: introduce
Date: Wed, 27 Sep 2023 15:23:20 +0000
Message-ID: <257651.c1737620026@nixpkgs.nixlore.dev>
In-Reply-To: <257651@nixpkgs.nixlore.dev>
References: <257651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257651#issuecomment-1737620026
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should support any single corporate platforms in that way. Ideally we would instead have some pub sub infrastructure, that every interested party can use. This should be possible, since pushes to the nixos* branches are triggered by hydra finishing evaluations.

> Sadly, this mirroring only happens twice per-day. By adding this workflow, we solve this by doing the push ourselves wherever new commits appear in the right branches.

The nixos branches are updated after completed hydra evaluations. The `-small` jobsets advance multiple times per day, the full jobsets at most once per day. Pulling two times per day sounds reasonable for me, even pulling 4, 8, 12 times per day would be fine.
