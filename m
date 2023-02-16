From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Add Developing the Test Driver
Date: Thu, 16 Feb 2023 21:21:49 +0000
Message-ID: <216660.rc1109035338@nixpkgs.nixlore.dev>
In-Reply-To: <216660.rc1109002670@nixpkgs.nixlore.dev>
References: <216660@nixpkgs.nixlore.dev> <216660.rc1109002670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216660#discussion_r1109035338
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/developing-the-test-driver.chapter.md b/nixos/doc/manual/development/developing-the-test-driver.chapter.md
> @@ -0,0 +1,43 @@
> [...]
> +4. Push the PR to `python-test-refactoring` and evaluate the PR on Hydra
> +5. Create a comparison URL by navigating to the latest build of the PR and adding to the URL `?compare=<previous>`. This is not necessary for the evaluation that comes right after the baseline.
> +
> +Review the removed tests and newly failed tests using the constructed URL; otherwise you will accidentally compare iterations of the PR instead of changes to the PR base.
> +
> +As we currently have some flaky tests, newly failing tests are expected, but should be reviewed to make sure that
> + - The number of failures did not increase significantly.
> + - All failures that do occur can reasonably be assumed to fail for a different reason than the changes.

As long as we don't mistake flaky Hydra for flaky tests, this would absolutely be a win.

We could perhaps move them to a `flaky` attrset, so that they can be fixed and moved back when they have a record of being reliable again.

Reasons to prefer dropping over moving:
 - less is more
 - satisfying

Reasons to prefer moving:
 - the state of the test remains visible, so that someone can pick it up and debug it
 - some tests need to evolve to a non-flaky state, as race conditions are discovered
 - no loss of coverage
 - [Hermit](https://developers.facebook.com/blog/post/2022/11/22/hermit-deterministic-linux-testing/)

Hermit emulates the scheduler deterministically. This should let us find debuggable counterexamples, I think. Might be too new/experimental, and might not support KVM. We'll want to run it only on the flaky tests, because it is slower by an order of magnitude, but NixOS isn't poor so that's not a reason to avoid it.

So yeah, I think moving those tests would be great!
