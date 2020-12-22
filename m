From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] boot.initrd.luks: add reusePassphrases support for YubiKey 2FA
Date: Tue, 22 Dec 2020 00:37:42 +0000
Message-ID: <107291.c749273197@nixpkgs.nixlore.dev>
In-Reply-To: <107291@nixpkgs.nixlore.dev>
References: <107291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107291#issuecomment-749273197
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps I should have rebased my branch on `master` instead?

@ctem That is correct. The common approach is to

* make a PR against `master`, merge it (it then becomes `nixos-unstable` after merge and Hydra CI), and then
* if a backport to stable is desired, make a PR against `release-20.09` (which then becomes `nixos-20.09` after merge Hydra CI) using `git cherry-pick -x` to create a `cherry picked from commit ...` line referencing the `master` commit.

Having a 20.09 PR open is also useful for easy testability. The best steps you should take are:

1. Make a PR against `master`
2. Make this PR a `Draft PR`, and explain in the issue description that the 20.09 backport will be done after the master PR
3. When the `master` PR is merged, replace the commit in this PR by one done with `git cherry-pick -x`, remove the `Draft` bit from the PR, and retarget this PR against `release-20.09` instead of `nixos-20.09`.
