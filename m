From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Mon, 04 Aug 2025 18:07:48 +0000
Message-ID: <146608.c3151858042@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-3151858042
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My opinion on the matter:
- We need to separate the "shellcheck issue" from the "pre-commit hook" issue. I have looked into adding shellcheck into CI and treefmt and there is tons of work that needs to be solved first.
- We can look at a pre-commit hook considering only the current treefmt configuration.
- I **really dislike** pre-commit.com (and thus `git-hooks.nix` which is based on it). It doesn't support auto-formatting the staged changes - it only throws errors and then I have to do something about it. That's so annoying. Also, IIRC, it's based on all that stupid "pushing and popping stashes" logic, which is really.. annoying.

My goal for Nixpkgs is an opt-in pre-commit hook that will just do the right thing: Autoformat every commit with `treefmt`, fail on those things that can't be auto-fixed and work seamlessly across rebases, for example when the base branch had a huge reformat after a nixfmt update or so. Or put differently: Nixpkgs developers should never have to think about manually running `treefmt` again.

All of that can be done, and I have done all of that in different pieces for different (internal) projects already, it just needs to happen.
