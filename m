From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release*: Support nixpkgsArgs for all release-*.nix files
Date: Fri, 11 Sep 2020 16:36:39 +0000
Message-ID: <97790.c691197471@nixpkgs.nixlore.dev>
In-Reply-To: <97790@nixpkgs.nixlore.dev>
References: <97790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97790#issuecomment-691197471
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's a bit unfortunate, because we can't remove the `nixpkgsArgs` argument from these functions, because otherwise you can't pass `--arg nixpkgsArgs ...`. But we also can't remove the default because then passing it isn't optional. And we also can't change the default to e.g. `null` because then that would be propagated to `release-lib.nix`, but that's not a valid value. And we also can't just use `@args` to capture all arguments and pass them on because then `--arg` doesn't work again. I think the only thing that might work is some logic to detect if the parameters are passed, and only then propagate them. But that's probably more code than just copy pasting this one default around. Sooo yeah.
