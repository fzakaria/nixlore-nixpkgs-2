From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go-modules/packages: Run unit tests under subdirs
Date: Sun, 26 Jun 2022 15:02:45 +0000
Message-ID: <173702.c1166558149@nixpkgs.nixlore.dev>
In-Reply-To: <173702@nixpkgs.nixlore.dev>
References: <173702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173702#issuecomment-1166558149
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like an eval error?
> 
> ```
> [...]
> error: Function called without required argument "testVersion" at /home/joerg/.cache/nixpkgs-review/pr-173702/nixpkgs/pkgs/development/tools/jira-cli-go/default.nix:1
> [...]

I'm confused. This PR neither touches the failing package nor anything that'd affect the evaluation of `testVersion` which is an alias for `testers.testVersion` as defined in toplevel/aliases.nix.

My caveman test doesn't catch an eval failure:

```
% git reset --hard upstream/staging
HEAD is now at fe5d77ff39b liburing: 2.1 -> 2.2
% curl -LSsf https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/173702.patch | git am
Applying: go-modules/packages: Run unit tests under subdirs
Applying: gucci: Disable integration tests.
Applying: skeema: Disable tests requiring network & fix deps
Applying: mmake: Disable non-localhost network access tests
Applying: delve: Fix tests on Linux, disable tests on Darwin
Applying: go-mtpfs: Disable tests req'ing USB attached devs
Applying: gitbatch: Fix tests requiring .git & writable HOME
Applying: kompose: Fix test dependencies
% nix eval .#jira-cli-go.name
"jira-cli-go-0.3.0"
```
