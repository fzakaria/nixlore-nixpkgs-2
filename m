From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Fri, 01 Aug 2025 12:14:33 +0000
Message-ID: <146608.c3144377615@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-3144377615
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe certainly optional hooks should become part of the developer experience at some point.
> 
> I feel like a simple config with formatting only would already provide a net benefit.

Agreed 


> Presumably treefmt can run quickly when pre-commit passes the list of changed files.

This is how treefmt works by default most of the time. After its first run, it caches the list of formatted files and only checks modified files in subsequent runs.

It can also be configured to ask git for the modified files instead of managing its own cache, iirc.

> Relying on nix-shell to "link" the tools should be fine; don't need the added complexity of `git-hooks.nix` for that.

Agreed, I'd prefer to avoid a dependency on git-hooks.nix if possible.


> Regardless of that, I think it's possible to configure pre-commit to use a config file in, say, `.git/hooks/.pre-commit.yaml`, where it doesn't get in the way, but we shouldn't have to rely on that. It's a double waste of potential that way.

Note that this can cause issues when working with git workftres. I often have to manually reinstall hooks when working in a worktree that is out of sync with the last worktree I installed hooks from.

This may be a fundamental issue with git hooks, though.

> What if the file came with a top comment that manages expectations and requirements based on the points brought up here, and lists @l0b0 as the file's primary maintainer?
> That way we get the benefit of opting in to these hooks, without handing off more responsibility to the CI team than they're comfortable with.

If we're starting off with a simple hook that only runs treefmt, then I suspect the CI team will be happy to help maintain it. At least, I don't object. But if @l0b0 is happy to be listed as a git hooks maintainer that's even better.
