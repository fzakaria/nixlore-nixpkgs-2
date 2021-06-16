From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tests/plotinus, or NixOS environment variables can not be merged
Date: Wed, 16 Jun 2021 09:13:22 +0000
Message-ID: <122244.c862193934@nixpkgs.nixlore.dev>
In-Reply-To: <122244@nixpkgs.nixlore.dev>
References: <122244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122244#issuecomment-862193934
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some variables can not be merged and defining them twice should be an error.

> I was thinking of using `map toList` in the merge function to avoid this problem.

This way everything becomes mergeable, so we can't check this anymore.

> > Using an RFC42-style submodule we can move this decision to the option declaration where the intent is clear and definitions can not break the merging.
>
> Isn't that orthogonal?

Considering the loss of checking, it's not.

> Assuming we make a distinct e.g. environment.variables.GIO_EXTRA_MODULES option, the question remains: what type does it have?

List of `:`-separated strings is a good starting point. It will be just a matter of declaring it.
