From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update.nix: Remove unicode from message
Date: Wed, 05 Apr 2023 03:16:33 +0000
Message-ID: <224746.c1496864911@nixpkgs.nixlore.dev>
In-Reply-To: <224746@nixpkgs.nixlore.dev>
References: <224746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224746#issuecomment-1496864911
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> automatic parsers should conform to the commit messages we actually have

As long as it's clear that we use that format, that's right. Currently, anyone who writes some one-off script without specifically knowing about this difference (e.g. me) will use the existing docs and expect `->`. They'll also tell people they don't comply with CONTRIBUTING if they notice a different format.

To be clear, I'm not opposed to the unicode symbol being used. I'm proposing a bug fix where we document one format, but do something different.

But the current state is broken. If we explicitly wants to use unicode, then we should make a different bug fix which:
- updates CONTRIBUTING.md
- updates the docs
- (optionally) changes the defaults in other scripts, because having inconsistent approaches means the parsing has to deal with `(->|→)`

Also, from the other comment:

> it is as simple as pressing Compose followed by those two characters.

That really depends on the system / layout / os, etc. I don't have the compose key, so when discussing this, I need to keep copy-pasting the symbol.
