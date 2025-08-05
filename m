From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Tue, 05 Aug 2025 14:09:39 +0000
Message-ID: <146608.c3155398562@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-3155398562
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you really check the results of every `treefmt` run manually? I don't. I trust `treefmt` and the underlying formatters to do the right thing. If a formatter can't be trusted this way, then it should not be included in our `treefmt` configuration to begin with.

I always look at the output "number of files formatted" as a sanity check. Usually I expect it to be a handful of files checked, and 0-1 modified.

Depending on the kind of changes I've been doing, I may check how they were formatted and use that to influence potential refactoring or tweaks, such as whitespace, comment positioning, single/multi-line lists, etc. Especially when using a heuristic formatter, like nixfmt, that can be influenced by the author's "intent".

I recall in [`0f3f710` (#427437)](https://github.com/NixOS/nixpkgs/pull/427437/commits/0f3f710c86878c769e3929692aab58f39cfbc09c) you moving some auto-formatted comments 😉 

If I'm doing a treewide reformat because the formatter itself has changed, then I'd be spot-checking the result just to feel confident in the formatter itself.

If I'm fixing someone elses badly formatted code, then I would only really care whether CI passes, so no real need to check the result in any detail.

---

TL;DR: if any tool has modified something as a result of my local changes, I'd like to know about it before committing. I don't ever want to blindly commit anything, unless maybe I'm intentionally doing a large treewide-style commit.
