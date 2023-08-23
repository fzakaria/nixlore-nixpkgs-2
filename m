From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 23 Aug 2023 22:22:34 +0000
Message-ID: <237439.c1690721747@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#issuecomment-1690721747
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs It's not just `checkReferences` anymore, but rather the `nixpkgs-check-by-name` CLI tool. I just wrote some [contributor docs in that PR](https://github.com/tweag/nixpkgs/tree/spp-1a/pkgs/test/by-name#readme) which contain some explanation and justification.

> When I first read this, it sounded like CI would always use the latest (as of the moment when CI is run) Hydra binary for `checkReferences` from the `nixpkgs-unstable` channel.

Yes, that's right. CI should fetch the `nixpkgs-unstable` channel, build (but actually just substitute) `-A tests.byName` from cache.nixos.org, then run it on the PR's tree.

> This would be bad, because if a bug in `checkReferences` were preventing CI from passing, we would not be able to fix the bug in the same PR as the change it was incorrectly blocking. In fact, we would need to not only submit two PRs, but wait for a channel-advance to occur between them. That would be extremely annoying.

I guess I haven't mentioned how I intend to implement the CI check. It should be a GitHub Action that does the above-described process. It being a GitHub Action will then allow unblocking CI immediately by just removing or turning off the respective `.github/workflows` file. Notably all Nixpkgs committers can turn off or rerun GitHub Actions workflows [here](https://github.com/NixOS/nixpkgs/actions) without even committing anything. So this shouldn't be a big concern.

> However after briefly skimming this PR, I can't find anything that obviously looks like "fetch the tool from the nixpkgs-unstable channel".

This PR is not up-to-date with the latest intentions and that's why I'm still leaving it as a draft. I will mark the PR as ready to review once it's up-to-date and mergeable. I will work hard to get to that point before the scheduled date.
