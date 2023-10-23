From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC 140 migration plan
Date: Mon, 23 Oct 2023 09:31:27 +0000
Message-ID: <258650.c1774791508@nixpkgs.nixlore.dev>
In-Reply-To: <258650@nixpkgs.nixlore.dev>
References: <258650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258650#issuecomment-1774791508
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if I don't want my packages

We don't have package owners.  Everybody is allowed to submit PRs against any package.

> to be trapped in this experimental feature?

This isn't an experimental feature; it's the future and it's long overdue.

I have plenty of automation that gets broken constantly because there is no reliable way to map from attrnames to files.  Overlays get silently disabled when I rebase nixpkgs because there's no restrictions on what code can see which files -- I can't count the number of times my override-patches have been silently dropped because somebody rewired `all-packages.nix` and found a new way to reference the package's definition without going through the attrname I'd overridden.  It's madness.
