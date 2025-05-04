From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backport action: Automatically delete old branches
Date: Sun, 04 May 2025 15:19:51 +0000
Message-ID: <128105.c2849273273@nixpkgs.nixlore.dev>
In-Reply-To: <128105@nixpkgs.nixlore.dev>
References: <128105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128105#issuecomment-2849273273
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This won't work because there are branches which would briefly (multiple hours) be head branches, but have PRs targeted against them, like `haskell-updates`. Deleting such a branch results in all PRs targeted against it being deleted.

That's not a problem, because those branches are protected, i.e. they can't be force-pushed or deleted. Thus they are also not deleted automatically after merge. I tested this in my fork and it works.

So setting "Automatically delete head branches" should solve this.

@NixOS/org can this be considered?
