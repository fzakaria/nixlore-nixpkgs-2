From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Fri, 07 May 2021 12:28:12 +0000
Message-ID: <118661.c834331580@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-834331580
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think changing the "base branch" is the problem here. Both https://github.com/NixOS/nixpkgs/commit/dfcfe50920c81302be069533514a16d4a48c6715 and https://github.com/NixOS/nixpkgs/commit/9468b073267c9159d79b89686fabd09367f74ac3 where pushed directly vs. using GH's merge button (in that case the merge commit would be signed by GitHub's OpenPGP key with ID 4AEE18F83AFDEB23). So the "you pushed a commit directly to master/release branch" part is actually technically correct but of course these kind of direct pushes are not lacking a PR so they could be considered fine (the problem is that our GitHub action doesn't seem to be able to verify that fast enough - one potential solution would be to delay the test for a few seconds if we want to allow manual merging/pushing of PRs via Git instead of GitHub).

I think the race condition is that GH takes a while to mark the corresponding PR as merged when pushing directly. Now the workflow shouldn't complain anymore:
```console
$ export GITHUB_REPOSITORY=NixOS/nixpkgs
$ export GITHUB_SHA=dfcfe50920c81302be069533514a16d4a48c6715
$ curl -s -H 'Accept: application/vnd.github.groot-preview+json' https://api.github.com/repos/$GITHUB_REPOSITORY/commits/$GITHUB_SHA/pulls | jq -r '.[] | select(.merge_commit_sha == "'$GITHUB_SHA'") | any'
true
```
