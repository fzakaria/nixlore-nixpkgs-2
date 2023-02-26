From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use `runTest` if a different `specialArgs` is required per node
Date: Sun, 26 Feb 2023 12:30:45 +0000
Message-ID: <218006.c1445349520@nixpkgs.nixlore.dev>
In-Reply-To: <218006@nixpkgs.nixlore.dev>
References: <218006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218006#issuecomment-1445349520
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil What do you think of `dependentAttrsOf` above? I think it solves the problem quite nicely while keeping the syntax for the general case simple; I don't think `nodes.<name>.{settings,specialArgs}` would be an improvement, or a viable migration, or a `nodes` syntax that we should encourage in other tools.

I think it might also solve the problem with `name` in nested `attrsOf`, although that's a bit of an antipattern (dicts in dicts should be dicts in records in dicts for extensibility / attrsOf in attrsOf should be attrsOf in submodule in attrsOf for extensibility)
