From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tests/plotinus, or NixOS environment variables can not be merged
Date: Wed, 16 Jun 2021 09:02:07 +0000
Message-ID: <122244.c862186141@nixpkgs.nixlore.dev>
In-Reply-To: <122244@nixpkgs.nixlore.dev>
References: <122244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122244#issuecomment-862186141
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The systemd-like approach requires that all definition sites agree that it's going to be mergeable, by defining a list. This is error prone.

I was thinking of using `map toList` in the merge function to avoid this problem.

EDIT: I was really just using systemd as an example of a custom merge function, not saying we should use the same merging approach. Sorry if that wasn't clear.

> Using an RFC42-style submodule we can move this decision to the option declaration where the intent is clear and definitions can not break the merging.

Isn't that orthogonal? Assuming we make a distinct e.g. `environment.variables.GIO_EXTRA_MODULES` option, the question remains: what type does it have? (But the idea sounds nice.)
