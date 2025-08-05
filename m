From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Tue, 05 Aug 2025 08:40:55 +0000
Message-ID: <146608.c3154126368@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-3154126368
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the pre-commit hook changed something, then the author should review the new diff and manually stage the new changes before committing. Just because something was changed automatically, doesn't necessarily mean it should be part of the current commit.

That's precisely where I disagree. Do you really check the results of every `treefmt` run manually? I don't. I trust `treefmt` and the underlying formatters to do the right thing. If a formatter can't be trusted this way, then it should not be included in our `treefmt` configuration to begin with.

> I don't have a solid example to hand, but it feels like committing with a partially staged diff (`git add --patch`) is one example that could result in potentially incorrect (or premature) treefmt results?

Yeah, that's precisely the case where the "pushing and popping stashes" approach is really bad. [`git-format-staged`](https://github.com/hallettj/git-format-staged) uses a very different approach, described in this [blog post](https://www.olioapps.com/blog/automatic-code-formatting). `git-format-staged` itself doesn't scale well, it's terribly slow because it doesn't parallelize at all. But the same approach can be taken and implemented efficiently, too.
