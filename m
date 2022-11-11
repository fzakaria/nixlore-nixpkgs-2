From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: ShellCheck trivial builder output
Date: Fri, 11 Nov 2022 04:13:12 +0000
Message-ID: <149934.c1311207619@nixpkgs.nixlore.dev>
In-Reply-To: <149934@nixpkgs.nixlore.dev>
References: <149934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149934#issuecomment-1311207619
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @KAction There's been a lot of discussion about variable quoting online, especially on Stack Overflow and the sister sites. Based on that it seems pretty clear that the expert consensus is that it's better to just always quote variables.
> 
> For general scripts that is also right and correct but in nix we control the contents of certain variables like `$out` and it is ensured that they never contain spaces.

It looks like these are the choices:

1. Abandon #133088, accepting a lower bar for the quality of the scripts here.
2. Quote `$out`, fixing the issue.
3. Add a `# shellcheck disable=SC2046` line above every bareword `$out`, cluttering the source, but making sure this and other checks are performed everywhere else.
4. Run `shellcheck --exclude=SC2046` or add `disable=SC2046` to `.shellcheckrc` to disable this check globally, which means at least every other check will run.
5. Ignore the exit code of `shellcheck`, making the output informative.
6. Start slowly, first disabling all checks except for one, then introducing checks one by one to improve the quality gradually.
7. ?

What do you suggest? I'm sort of partial to introducing rules one by one, and I'm willing to help de-linting files en masse if there's a decent chance the result will be merged.
