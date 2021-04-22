From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.angr: don't override unicorn
Date: Thu, 22 Apr 2021 07:07:53 +0000
Message-ID: <120113.c824597220@nixpkgs.nixlore.dev>
In-Reply-To: <120113@nixpkgs.nixlore.dev>
References: <120113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120113#issuecomment-824597220
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost all of those packages should not do so. The reason is that you can't have two versions of the same Python package in `$PYTHONPATH`.
It's fine for e.g. `pytest` since that's not in `propagatedBuildInputs`.
`home-assistant` is not in `pythonPackages`, so there's no problem.
We make a few exceptions for big packages like Django but such overrides should be subject to discussion before introducing them.
@FRidh @jonringer We should add this to the manual.
@SuperSandro2000 You prematurely merge or close pull requests time and time again. There are many people who take more care reviewing contributions ~and learning about the Nix ecosystem~. You'd be well-advised not to overestimate your own abilities and to sometimes seek the expertise of others.
