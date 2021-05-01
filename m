From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell infrastructure: moving forward without peti
Date: Sat, 01 May 2021 07:46:19 +0000
Message-ID: <121140.c830573332@nixpkgs.nixlore.dev>
In-Reply-To: <121140@nixpkgs.nixlore.dev>
References: <121140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121140#issuecomment-830573332
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me see if I can summarize the discussion up until now with respect to our suggested workflow moving forward.

The members of the Haskell team (for now, me, @sternenseemann, and @maralorn) will take turns fixing up the `haskell-updates` branch and merging it into `master`.  This process will take place over the span of two weeks.  The following steps describe this process:

1. Opening a PR for merging the `haskell-updates` branch into `master`.
1. Immediately after opening the PR, do the following:
    1. Update the stackage resolver in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml` and the pins for all the packages from Stackage Nightly.  Commit this. (~~I think we don't have a script to do this automatically, but we probably should.~~ _edit_: There is a script for this in https://github.com/NixOS/nixpkgs/pull/121391 called `maintainers/scripts/haskell/update-stackage.sh`.)
    2. Update the `all-cabal-hashes` file in `pkgs/data/misc/hackage/default.nix` to point to the latest state of Hackage.  Commit this.  (_edit_: There a script that does this automatically in https://github.com/NixOS/nixpkgs/pull/121391 called `maintainers/scripts/haskell/update-hackage.sh`.)
    3. Push these two commits to GitHub on the `haskell-updates` branch.
4. `hackage2nix` will be automatically run by a GitHub action.  The changes here will be automatically be committed and pushed to the `haskell-updates` branch by the GitHub action.  (I imagine in the first week or month or so, we may not have this github action, so we may have to do this by hand. _edit_: Below we discussed that we may or may not want a GitHub action for this.  There is a script to do this in https://github.com/NixOS/nixpkgs/pull/121391 called `maintainers/scripts/haskell/regenerate-hackage-packages.sh`.)
5. This should cause the `hackage-updates` jobset on Hydra to run.  This might take a couple hours to finish?  After this runs, we should get a list of newly broken Haskell packages, along with evaluation errors.
6. (This might happen a day or so later...) For any packages that are newly broken on Hydra, check if there is a maintainer for the package in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`.  If there is, then ping the maintainer on the PR opened in step 1.  (This seems like it would be quite annoying to do in practice, so it would be great to automate this.  I imagine this would be non-trivial to automate though.)
7. Over the course of the next two weeks, people will send PRs to the `haskell-updates` branch which unbreak packages.  These may be packages that were newly broken, or they may be packages that have been marked broken for a long time.
8. After any PRs merged into `haskell-updates`, `hackge2nix` will run automatically in the GitHub action.  This is quite convenient.  Alternatively, people sending PRs are also free to run `hackage2nix` within their PRs with the `maintainers/scripts/haskell/regenerate-hackage-packages.sh` script.
8. At the end of the two weeks, the maintainer is responsible for doing the following:
    1. Fix up any evaluation errors on `haskell-updates`.  See [this blog post](https://functor.tokyo/blog/2020-06-02-evaluating-nixpkgs) for a way to check this locally.  We absolutely don't want any evaluation errors on `master`.
    2. Mark any packages Haskell packages that are still failing to build on Hydra as `broken`.  (It'd be nice to have a script to do this automatically.)  Make sure to commit and push.  The GitHub Action will run which will regenerate `hackage-packages.nix` and mark things as newly broken.  Possibly wait for Hydra to run and confirm that there are now no non-broken packages that fail to build.
    3. Merge the above `haskell-updates` PR into `master`.

(In practice, we could probably have each maintainer be responsible for steps 4 to 8, and then steps 1 and 2 immediately after step 8.)

@maralorn @sternenseemann Does my understanding mirror what you guys are thinking?

----------------------------------

One question I have is whether or not we should merge `master` into the `hackage-updates` branch at any point during this process.  I'm worried that the `haskell-updates` branch/PR will effectively be behind `master` by 2 weeks by the point we merge it in, so it may cause mass rebuilds in Haskell packages on `master`.  For example, if one of the dependencies of GHC has changed.

I think peti would sometimes rebase `haskell-updates` on `master`, but I'm not sure of the reasons for this, or what would cause him to do this.
