From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Occasional `pkgs/by-name` checkout failure
Date: Fri, 22 Sep 2023 20:49:59 +0000
Message-ID: <256756.c1732018391@nixpkgs.nixlore.dev>
In-Reply-To: <256756@nixpkgs.nixlore.dev>
References: <256756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256756#issuecomment-1732018391
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Here](https://github.com/NixOS/nixpkgs/actions/runs/6223757763/job/16890447251) is the failed workflow run.

It looks the same as https://github.com/actions/checkout/issues/36, but there the problem seems to have been that the PR was merged before the workflow was able to run.

This doesn't appear to be the case here though, because the workflow failed at exactly 2023-09-18 14:12:57 but the PR was only merged days later. However, the PR was opened at
exactly 2023-09-18 14:12:45, just 12 seconds before the workflow failed.

I think the problem can occur when the PR has a merge conflict, or GitHub hasn't computed the merge commit yet, so the ref isn't valid yet.

Relevant GitHub docs are [here](https://docs.github.com/en/rest/pulls/pulls?apiVersion=2022-11-28#get-a-pull-request):

> The value of the mergeable attribute can be true, false, or null. If the value is null, then GitHub has started a background job to compute the mergeability. After giving the job time to complete, resubmit the request. When the job finishes, you will see a non-null value for the mergeable attribute in the response. If mergeable is true, then merge_commit_sha will be the SHA of the test merge commit.

Kind of makes sense, can't get a merge ref before that.

I think the best way around this would be to fetch both the latest base branch commit and the PR's head commit, then do an explicit `git merge` (and skip the worflow if there's a conflict).
