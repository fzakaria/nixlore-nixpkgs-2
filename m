From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Fri, 01 Aug 2025 10:38:02 +0000
Message-ID: <146608.c3144109645@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-3144109645
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe certainly optional hooks should become part of the developer experience at some point.

I feel like a simple config with formatting only would already provide a net benefit.
Presumably treefmt can run quickly when pre-commit passes the list of changed files. Relying on nix-shell to "link" the tools should be fine; don't need the added complexity of `git-hooks.nix` for that.

Regardless of that, I think it's possible to configure pre-commit to use a config file in, say, `.git/hooks/.pre-commit.yaml`, where it doesn't get in the way, but we shouldn't have to rely on that. It's a double waste of potential that way.

What if the file came with a top comment that manages expectations and requirements based on the points brought up here, and lists @l0b0 as the file's primary maintainer?
That way we get the benefit of opting in to these hooks, without handing off more responsibility to the CI team than they're comfortable with.
