From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Tue, 05 Aug 2025 00:27:08 +0000
Message-ID: <146608.c3152875329@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-3152875329
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure I follow

I think the issue isn't about whether something is auto-fixable or not, but about whether anything occurred at all.

If the pre-commit hook changed something, then the author should review the new diff and manually stage the new changes before committing. Just because something was changed automatically, doesn't necessarily mean it should be part of the current commit.

I don't have a solid example to hand, but it feels like committing with a partially staged diff (`git add --patch`) is one example that could result in potentially incorrect (or premature) treefmt results?

Another example my be cases where there are more than one acceptable formats. `treefmt` may default to one, but the author should review and consider if they prefer another. E.g. single-line vs multi-line lists.

---

As for `pre-commit` and `git-hooks.nix`, I'm also not a huge fan. Although it seems to be somewhat of a defacto standard.

If we could implement our own hooks with minimal effort and maintenance, that would be my preference. But I won't block using pre-commit as an initial starting point.
