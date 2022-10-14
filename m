From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github/workflows: use ofborg-eval context for pending status
Date: Fri, 14 Oct 2022 14:05:26 +0000
Message-ID: <195984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195984
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## What we want

If I understand correctly, we want new(ly updated) PRs to get a "Waiting for OfBorg" pending [status](https://docs.github.com/en/rest/commits/statuses), so that they stay pending at least until OfBorg is summoned.

## What is currently happening

When a PR is created, the `pending-set.yml` workflow creates a pending status with context `Waiting for ofborg` and description "This pending status will be cleared when ofborg **starts** eval.".

However, the `pending-clear.yml` workflow only runs when the OfBorg check suite becomes `completed`, which happens when all of the [**check runs**](https://docs.github.com/en/rest/guides/getting-started-with-the-checks-api) (not statuses) created by OfBorg are `completed` (you can see the check runs posted by OfBorg in the "Checks" tab of a PR, under the "OfBorg" drop-down). This only happens once OfBorg **finishes** evaluation, because it then [posts](https://github.com/NixOS/ofborg/blob/released/ofborg/src/tasks/evaluate.rs#L469) the "Evaluation Performance Report" check run, but it can happen again e.g. when all queued packages are done building.

As far as I can tell, the `ofborg-eval-started` status introduced in https://github.com/NixOS/ofborg/pull/527 does not change anything (since it is a status and not a check) and can be removed (independently from this change).

## Proposed fix

Instead of adding a pending status with context `Wait for ofborg`, make the context `ofborg-eval` and the description "Wait for OfBorg...". That way, the status will be reused by OfBorg when it starts evaluation and we don't need to clear it any more.

## Will this work?

I think so. I tested this on [my fork](https://github.com/ncfavier/nixpkgs/pull/1). After creating the PR, the pending status was set as expected:

![screenshot-2022-10-14-144523](https://user-images.githubusercontent.com/4323933/195863175-db58501a-1caa-43a4-ab5d-1f1d296ff311.png)

Then, after simulating OfBorg by running

```
curl -H "Authorization: Bearer $MY_TOKEN" \
    -d '{"context": "ofborg-eval", "state": "success", "description": "^.^"}' \
    "https://api.github.com/repos/ncfavier/nixpkgs/commits/$SHA/statuses"
```

the status was correctly overwritten:

![screenshot-2022-10-14-145104](https://user-images.githubusercontent.com/4323933/195863505-5ecf97a8-7e68-4766-9458-829a25d168b3.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/195984
base-commit: 6594eb2fc86e22005f48aaeb1011b5a72d99e58e
