From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] haskell: update package set
Date: Sat, 15 May 2021 10:34:30 +0000
Message-ID: <122719.c841637107@nixpkgs.nixlore.dev>
In-Reply-To: <122719@nixpkgs.nixlore.dev>
References: <122719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122719#issuecomment-841637107
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sternenseemann @maralorn I have two things I wanted to ask you guys.
> 
>   * It looks like `test-writers` (which is in `mergeable`) is failing on Darwin:
>       
>     * https://hydra.nixos.org/build/142924779
>     * https://hydra.nixos.org/build/142598199
>     * https://hydra.nixos.org/build/142598199/nixlog/17
>       
>     I think we should definitely avoid having things in `mergeable` that don't actually belong in mergeable.  Before merging this PR to `master`, if `test-writers` isn't fixed on Darwin, I'd like to mark `test-writers` as broken on Darwin, or just completely (temporarily?) remove it from our `mergeable` job.

We can temporarily just have `tests.writers.x86_64-linux` and `tests.writers.aarch64-linux` in there. However we *should* fix that test at some point since it is actually the haskell writer that fails. Unfortunately I can't really investigate because I don't have access to a darwin machine currently.

>   * We still have about 400 failed jobs on the `haskell-updates` jobset on Hydra, but most of them are on aarch64 or darwin: https://hydra.nixos.org/eval/1670116.
>     I'd like to merge this PR in to `master` by 2021-05-20 (which should give us a day of padding before the branch-off).  Before merging this PR in, I'm guessing we should mark these packages as not supported on the platforms they are failing on?  Do you guys have any good ideas of how to do this other than basically manually?
>     I merged in #122806, but that was only a few packages.
>     _edit_: I imagine we do have enough information in the `hydra-report.hs` script to generate at least something for `unsupported-platforms`.

I don't like the idea of rushing this just to have a clean jobset. There is some nuance to these failures, for example a lot of the `aarch64-linux` failures can be remedied by disabling tests, many darwin builds are fixed by adding the necessary frameworks manually (seems like cabal2nix can't really figure out apple sdk frameworks?). Also some failures are clearly upstream bugs we should at least report, so we can get the additional platform support.

Adding them to `unsupported-platforms` in some automated fashion would have an out of sight out of mind effect I don't really like. Instead I'd propose to only do this *after* branch off in a PR targeting the release branch, so the 21.05 package set is cleaned up without influencing our overview of the unstable one.
