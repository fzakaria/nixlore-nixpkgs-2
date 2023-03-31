From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: add package-option
Date: Fri, 31 Mar 2023 09:39:52 +0000
Message-ID: <213482.c1491638462@nixpkgs.nixlore.dev>
In-Reply-To: <213482@nixpkgs.nixlore.dev>
References: <213482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213482#issuecomment-1491638462
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should've never been merged without a review/reaction from the module maintainers (in this case @colemickens and I)!

Ideally, we'd get pinged automatically, but this didn't work here.
@NickCao for the future: Please make sure that the maintainers were pinged before merging PRs. Thanks.
(@SebTM if possible, you'd also make sure that the maintainers get pinged (s. `meta.maintainers`))

In the past, I was against this change, but there have been enough requests and changes to make it desirable/necessary.
The two use-case that should be supported are:
1) Users that don't want our NixOS wrapper
2) Home Manager users

This PR seems to support both so at least the change is fine in this case - thanks :)

I was also wondering whether we should pass `extraSessionCommands`, etc. to the overridden `cfg.package` but I guess it might be best not to do so as users can completely override that package by themselves anyway.

I only miss a good commit message but it should be fine given that our Nixpkgs standards are pretty low anyway.

Edit: Oh, and https://github.com/NixOS/nixpkgs/pull/185157 should've been considered too! (we often tend to miss existing PRs in Nixpkgs... :o sometimes it's due to GitHub's bad search functionality though)
