From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell infrastructure: moving forward without peti
Date: Sat, 01 May 2021 09:16:47 +0000
Message-ID: <121140.c830593188@nixpkgs.nixlore.dev>
In-Reply-To: <121140@nixpkgs.nixlore.dev>
References: <121140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121140#issuecomment-830593188
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excellent write-up @cdepillabout. This is very close to what I would envision. Couple of remarks:

> Immediately after opening the PR, do the following: <update-hackage>, <update cabal hashes>

Yeah, we should have scripts for that. Working on that right now based on #86699.

> hackage2nix will be automatically run by a GitHub action. The changes here will be automatically be committed and pushed to the `haskell-updates branch by the GitHub action. (I imagine in the first week or month or so, we may not have this github action, so we may have to do this by hand.)

I am not one hundred percent sure about the github action anymore. It sounds convenient, but when we can tell people please run "maintainers/scripts/haskell/regenerate-haskell-packages.sh" as part of your commit. It has the big advantage that people can actually test their commit and it doesn‘t feel like a huge burden. Also we clutter the commit history with less commits. But we can of course add this github action at any point in time.

> (This might happen a day or so later...) For any packages that are newly broken on Hydra, check if there is a maintainer for the package in pkgs/development/haskell-modules/configuration-hackage2nix.yaml. If there is, then ping the maintainer on the PR opened in step 1. (This seems like it would be quite annoying to do in practice, so it would be great to automate this. I imagine this would be non-trivial to automate though.)

I am actually trying right now to automate this. It ought to be possible. But no promises.

> One question I have is whether or not we should merge master into the hackage-updates branch at any point during this process.

Yes that is a good point. My thoughts are this:

* I am not sure about the exact timings anyway, e.g. when to fork off haskell-updates and when to update hackage. If we do both immediately after the merge we guarantee that we are always two weeks out-dated. I could imagine rather fixing the start of the PR than the end. e.g. every two weeks. Fork master, do the update, initiate stabilisation period and merge as soon as everything looks fine.

* No matter how we do it, merging master in about two or three days before intended merge is a good idea. (But also not super important, we can never be sure that no one master breaks our packages anyway.)

* I only have a strong opinion that merging master into haskell-updates should generally be avoided shortly before merging because it increases the risk of mass hydra rebuild and flying blind.

* peti sometimes did rebase stuff to make the history cleaner. I think we should just not do that. If we don‘t have the nightly cron-job our history will look nicer anyways.
