From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contributing.md: change labels on backported PRs
Date: Thu, 14 Jan 2021 07:23:43 +0000
Message-ID: <109263.rc557097705@nixpkgs.nixlore.dev>
In-Reply-To: <109263.rc557027255@nixpkgs.nixlore.dev>
References: <109263@nixpkgs.nixlore.dev> <109263.rc557027255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109263#discussion_r557097705
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CONTRIBUTING.md b/.github/CONTRIBUTING.md
> @@ -57,6 +57,7 @@ Follow these steps to backport a change into a release branch in compliance with
>  3. Create a branch for your change, e.g. `git checkout -b backport`.
>  4. When the reason to backport is not obvious from the original commit message, use `git cherry-pick -xe <original commit>` and add a reason. Otherwise use `git cherry-pick -x <original commit>`. That's fine for minor version updates that only include security and bug fixes, commits that fixes an otherwise broken package or similar. Please also ensure the commits exists on the master branch; in the case of squashed or rebased merges, the commit hash will change and the new commits can be found in the merge message at the bottom of the master pull request.
>  5. Push to GitHub and open a backport pull request. Make sure to select the release branch (e.g. `release-20.09`) as the target branch of the pull request, and link to the pull request in which the original change was comitted to `master`. The pull request title should be the commit title with the release version as prefix, e.g. `[20.09]`.
> +6. When the backport pull request is merged and you have the necessary privileges you can also replace the label `9.needs: port to stable` with `8.has: port to stable` on the original pull request. This way maintainers can keep track of missing backports easier.

Good question, I got confused about this recently as well. A [quick scan of the first 10 pages](https://github.com/NixOS/nixpkgs/issues?page=1&q=is%3Aclosed+label%3A%228.has%3A+port+to+stable%22) suggests that more than 90% of the time they are used like proposed; The backport PR doesn't receive any additional labels.

I'd also prefer it that way. There is no need to keep track of the state of a backport PR and at the same time it is important to have two bits of information on PRs to unstable. One to indicate that it needs to be backported and the second to distinguish those that got successfully backported from those that accidentally didn't receive the first label.
