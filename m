From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A strategy for evolving the `pkgs/by-name` CI checks
Date: Wed, 27 Sep 2023 19:33:35 +0000
Message-ID: <256788.c1737965650@nixpkgs.nixlore.dev>
In-Reply-To: <256788@nixpkgs.nixlore.dev>
References: <256788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256788#issuecomment-1737965650
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was pointed out that the above text is really hard to digest. So here's my attempt at a more visual explanation.

## With only a single check

When there's only one check, Nixpkgs can only be in two states, pretty simple:

![Copy of Untitled Diagram drawio](https://github.com/NixOS/nixpkgs/assets/20525370/ce0eb47c-ce1f-475d-bc54-1e9ebbe39c52)

Here are the Nixpkgs state transitions from the (latest) base commit to the merge commit that should pass in CI:
```mermaid
stateDiagram-v2
    invalid: Check fails
    old: Check succeeds

    invalid --> old
    old --> old
```
We can only get back to the "Check fails" state if a PR gets merged even if CI fails.
And once there, only a PR that fixes the check will pass CI.

## With a new stricter check

With a new stricter check, Nixpkgs can now be in three states:

![Untitled Diagram drawio(3)](https://github.com/NixOS/nixpkgs/assets/20525370/7be09f84-c859-4460-89cc-0fc7e001dfac)

Here are the Nixpkgs state transitions from the (latest) base commit to the merge commit that should pass in CI:
```mermaid
stateDiagram-v2
    invalid: Both checks fail
    old: Old check succeeds
    new: New check succeeds

    invalid --> old
    invalid --> new
    old --> old
    new --> new
    old --> new
```
Noteworthy here is that:
- If a CI check runs for a PR where the base branch already passes the stricter check, the PR must also pass that check.
- It's only possible to go from "New check succeeds" to "Old check succeeds" from merging a PR that wasn't updated since the new stricter check was introduced
- To go from "Old check succeeds" to "New check succeeds", manual work is required to regularly check master for some time, fixing it with the new checks as old PR's get merged. The goal is for the base branch to succeeding with the new checks 100% of the time, so that any PR's based on it will also be using the new check.

Expand for a part that's not necessary
However, writing down that last point, it's a bit too manual imo. Maybe that can be automated by:
- Running this CI check not only for PRs, but also for the master branch. If the new stricter check fails (while the old one succeeds), automatically create an issue that pings me. I'll see this and create a PR that fixes it.
- After such PR's are merged, and once we've gone say a week without any new automatic issues created, it means that no PR's breaking the new checks have been merged for a week.
- At this point we can get rid of the old check and go back to the simpler single check scenario
