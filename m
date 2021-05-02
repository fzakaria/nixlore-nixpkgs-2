From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell infrastructure: moving forward without peti
Date: Sun, 02 May 2021 14:17:46 +0000
Message-ID: <121140.c830816599@nixpkgs.nixlore.dev>
In-Reply-To: <121140@nixpkgs.nixlore.dev>
References: <121140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121140#issuecomment-830816599
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had a meeting on the NixOS Discord today.  Here is a rough list of what we discussed:

## Scripts for Maintanance

In https://github.com/NixOS/nixpkgs/pull/121391 @maralorn put together a few scripts for various maintainance tasks related to updating Haskell packages here in Nixpkgs.  For example, bumping the Stackage packages, updating the Hackage pin, updating the Hackage packages.

There was a question as to whether or not we want separate scripts that also make a Git commit after bumping/updating.  I don't know if we came to a very strong consensus, but it did seem like it might be nice to make sure our commit messages are always the same.  Although it also seemed like we might want to run each script _without_ creating a new commit.

One way to solve this would be to add an optional `--do-commit` flag to each script.  If you pass this flag, then the script does a `git commit` at the end of the script with a good commit message.

## Hydra

@sternenseemann put together a PR that updates the Hydra release file for the `haskell-updates` branch: https://github.com/NixOS/nixpkgs/pull/121407

We need someone to change the configuration fo the `haskell-updates` jobset on Hydra.  After merging #121407, ~~@sternenseemann is going to try to get @grahamc to do this.  (@sternenseemann, if you can't get a hold of @grahamc, please raise that issue here and we'll try to figure out how we can make this happen)~~ (This is all done, probably no intervention necessary in the near future).

It appears that if you sign into Hydra with your GitHub account, you are able to trigger a re-evaluation at any time.  The Haskell maintainers will probably frequently use this feature when maintenance work.

## Workflow

We had various discussions on what we want our workflow to look like moving forward.  It seems like we all don't want to have a lot of hard-and-fast rules, but try to play things by ear.  Here is what we did decide to:

- The people in the @NixOS/haskell team would each take responsibility of merging `haskell-updates` into `master` once every two weeks.  This means that during every two week period, the person who's turn it is needs to merge `haskell-updates` into `master` at least once.  It doesn't matter when you do it during the two week period.
- Since there are 3 of us in the team, we would each be ultimately responsible for this once every 6 weeks.
- If one of us gets busy, then he will let the other team members know and someone else will fill in.
- If you update `hackage-packages.nix` and one of the Haskell packages breaks that has a maintainer, then you have to ping that maintainer on the `haskell-updates` PR and tell them it is broken.  You need to give them at least 7 days to respond before merging `haskell-updates` to `master`.  If they don't respond to fix the problem, then you mark their package as broken.
- You don't necessarily have to wait 7 days if you're willing to fix the problem yourself.  Also, you're free to merge `haskell-updates` into `master` more than just once every two weeks as long as you're careful to make sure nothing big has started to break.
- You can only merge `haskell-updates` into `master` when the `mergeable` job from https://github.com/NixOS/nixpkgs/pull/121407 has passed on Hydra.
- At the start of your 2 week period, you should probably bump the Stackage Nightly version along with Hackage packages.

The initial rotation will go:

1. @maralorn (2021-05-01 to 2021-05-14)
2. @cdepillabout (2021-05-15 to 2021-05-28)
3. @sternenseemann (2021-05-29 to 2021-06-11)

At the end of your rotation, create a new PR for `haskell-updates` and tag the next person so they know it is their turn.

## Documentation

@maralorn created an issue about documentation: https://github.com/NixOS/nixpkgs/issues/121403.

We also discussed that at the very least we'd like to get our workflow documented for the `haskell-updates` branch.  @maralorn might work on this during the next two weeks.  If he doesn't get to it, then I will do it during my two weeks.

## Future Improvements

We talked about various future improvements we'd like to make.  This is mostly stuff that would help with our maintenance of Haskell stuff in Nixpkgs.

- @maralorn is currently writing a script for querying hydra for broken builds.  The script then queries maintainers for those packages. It will produce a message that can be copy-and-pasted to GitHub to warn maintainers that their Haskell packages are now broken.  @maralorn also wants to expand the maintainers in configuration-hackage2nix file.  Moving forward, we'd like to almost completely stop caring about Haskell packages in Nixpkgs without maintainers (well, except for the "important" packages like `lens`, `aeson`, etc).

- @maralorn is writing a related script for automatically marking Haskell packages as broken based on their most recent hydra status.

- We discussed that it would be nice to rewrite hackage2nix to automatically mark packages as broken that have transitive dependencies that are broken.

    There are a couple problems with this:
    
    - We could just _not_ do this.  This means that if a package is only broken because it has transitive dependencies that are broken, then we don't mark it as broken.  This is apparently okay in terms of Hydra evaluations.  However, it makes Hydra's output harder to understand (since it is hard to tell exactly which packages need to be fixed).
    - When a package's transitive dependencies are broken, sometimes it is just a dependency of the tests that is broken.  However, we may disable the tests in `configuration-common.nix`, so `hackage2nix` doesn't know that the tests can be ignored.  One way to work around this is to have a list of packages that need tests disabled in `configuration-hackage2nix.yaml`, but we don't want this file to get _too_ complicated.

- We think it would be possible to `jailbreak` packages automatically in `hackage2nix`.  There are of course dangers with doing this.

- We should be able to auto-generate a list of "support levels" for Haskell packages.  For instance, packages with a maintainer that compile successfully, packages without a maintainer but known to compile, packages without a maintainer but jailbroken, packages without a maintainer and with tests checks disabled (this is the scary category).

    However, we're not sure who exactly would want this information, so the priority of this is probably lower than the other potential improvements.
