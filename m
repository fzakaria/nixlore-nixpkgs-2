From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Tue, 22 Aug 2023 12:00:57 +0000
Message-ID: <245394.c1688050051@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1688050051
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a simple modification to my system configuration, I was able to make `builds` communicate with its Redis instance via loopback, and can confirm that the problem is solved and the web UI behaves correctly, with the build being submitted.

Sadly, it seems that `builds` suffers from a defect in its derivation. Due to the commenting of [line 948 of `default.nix`](https://github.com/NixOS/nixpkgs/blob/0b6f3e17dda02c9cf1e8edc6e411ba37093f09e2/nixos/modules/services/misc/sourcehut/default.nix#L948) at the end of year 2021, the [`control`](https://git.sr.ht/~sircmpwn/builds.sr.ht/tree/b456338259c82664eb0e2ea1b54fd8afe97fa49f/item/images/control) script in charge of running the images is not getting copied to the `lib/images` directory of the service derivation, resulting in a
```
run_build panic: boot: fork/exec /nix/store/<hash>-buildsrht-worker-images/images/control: no such file or directory
```
In addition, the `control` script contains many hard-coded absolute paths, meaning that it hasn't been fixpath'ed nor parameterized, making it broken by default.

Again, this is an easy issue to solve, as the reason for commenting that line is no longer applicable, any future re-occurrence of the problem can be easily side-stepped, and the absolute paths can all be replaced by store paths and build-time parameters. What troubles me the most is that, once again, this bug has been sitting there for more than a year, with 3 intervening NixOS releases shipping broken code and no failure detected by the testing suite.

That said, I begin to wonder if it is meaningful to hold back on the merge of this PR, @christoph-heiss. Your updates are not breaking any of the core services that people seem to actually use (`git` and `meta`), and the other services seem to be broken from the start, so a version bump wouldn't hurt them, either. I think that, strategically speaking, it would make sense to have this global minor version bump committed, and then flesh-out the rest in subsequent PRs (after all, we are on `unstable`). Otherwise, I feel like the testing process of this PR would take too long and make it disappear in the PR soup from hell, wasting everybody's time.

Or, maybe we should ask for help on Discourse, and have other Sourcehut administrators provide suggestions.

@fgaz, sorry to trouble you again, but I noticed that you lamented the lack of meaningful Minio integration in https://github.com/NixOS/nixpkgs/issues/164440. Does this mean you are using any other service besides `meta` and `git` that are not Git LFS? Can you provide some insight into any other broken things not caught by mainstream users?
