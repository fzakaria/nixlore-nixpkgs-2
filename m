From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Mon, 04 Aug 2025 18:15:02 +0000
Message-ID: <146608.c3151878244@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-3151878244
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really dislike pre-commit.com (and thus git-hooks.nix which is based on it). It doesn't support auto-formatting the staged changes - it only throws errors and then I have to do something about it. That's so annoying. Also, IIRC, it's based on all that stupid "pushing and popping stashes" logic, which is really.. annoying.

It does auto-format, but it throws an error so that `git commit` fails and you review the changes. If you blindly commit you're risking committing something where a check failed. If you decide to implement that, you'll have to know which tool behaves with 100% guarante of only formatting when it fails, which they don't.

> My goal for Nixpkgs is an opt-in pre-commit hook that will just do the right thing

Yeah, if you only stick to only Nix formatting that's doable :)
