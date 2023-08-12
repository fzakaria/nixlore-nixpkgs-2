From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `substituteAll` is a terrible function and we need to stop using it / fix it
Date: Sat, 12 Aug 2023 14:16:04 +0000
Message-ID: <237216.c1675935302@nixpkgs.nixlore.dev>
In-Reply-To: <237216@nixpkgs.nixlore.dev>
References: <237216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237216#issuecomment-1675935302
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be still a Bash program?

I think it's pure bash because that makes it easy to use as part of bootstrapping.
As for the `pkgs.substituteAll` derivation function, I don't think it has the same requirement, but we might as well reuse what we have.

> > Maybe something could be achieved with structuredAttrs

> prefixing the env vars or dumping the argument to `substituteAll` into a file via `builtins.toJSON` and `passAsFile`.

Or we could use command line arguments. I don't think the limitations of the process env+args memory space apply here because it's pure bash without any `execv`. Testing needed I guess.
