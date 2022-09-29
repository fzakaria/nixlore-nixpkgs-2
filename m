From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: Could we enable the imap extension on darwin by default?
Date: Thu, 29 Sep 2022 11:49:20 +0000
Message-ID: <190514.c1262165670@nixpkgs.nixlore.dev>
In-Reply-To: <190514@nixpkgs.nixlore.dev>
References: <190514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190514#issuecomment-1262165670
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I did some digging into this, because it's a very good question.

The reason for it not being enabled by default on darwin is because it wasn't enabled by default *before* we migrated to our modular build of PHP.

The latest release branch *before* the modular build was 19.09 and here's the PHP definition from that time, where I have highlighted the line that we emulated by leaving it disabled after that big refactoring: https://github.com/NixOS/nixpkgs/blob/nixos-19.09/pkgs/development/interpreters/php/default.nix#L18 -- so in 19.09 it was disabled on darwin.

Inspecting that line further, the last time it was changed before that I linked it as of 19.09 was as part of a refactoring in July 2018: https://github.com/NixOS/nixpkgs/commit/ae9932e4312991cc3d3d611f541bab7d6567f392 -- however, this commit actually didn't change the fact if it was enabled or not.

So looking back ever further I found this, the commit `php: Now builds on darwin` authored in June 2016: https://github.com/NixOS/nixpkgs/commit/d4babc49dcf0db770cc49f6e1cda7b89fdf0fca7

That made a bunch of changes to the PHP definition, in which, one of the changes was to disable the imap extension on darwin.

So I would assume that at that time, in June 2016, either `uwimap` as a dependency or the `imap` PHP extension itself actually didn't build on darwin, hence it was disabled to make PHP build at all on darwin.

Digging deeper:
- Here's the PR for that latest commit to fix the build back in 2016: https://github.com/NixOS/nixpkgs/pull/16078
- And the corresponding issue: https://github.com/NixOS/nixpkgs/issues/15818

In the issue we can conclude that `uwimap` didn't build on darwin at that time. So it was a reasonable desicsion back then to disable that extension.

Of course... now... 6 years later... this may not be a problem anymore and maybe we should revisit this :wink:
