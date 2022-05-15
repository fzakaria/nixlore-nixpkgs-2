From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.35.2 breaks nixos-rebuild with flake repo owned by non-root user
Date: Sun, 15 May 2022 14:40:15 +0000
Message-ID: <169193.c1126955209@nixpkgs.nixlore.dev>
In-Reply-To: <169193@nixpkgs.nixlore.dev>
References: <169193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169193#issuecomment-1126955209
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see it justified to put all people at risk because some people want to use an experimental feature. Not that I'm against people using experimental features, but when this means that other people should just live with less security, a line is crossed for me.

That being said, weakening the default git is not a solution to me at all. But what about another git derivation? Something like pkgs.gitInsecure should be enough and we can wrap nix with that. This way I get security on my production servers while people who want to use nix/git interaction can do so without being hit by that bug. That would be a workaround until the nix people fix the issue on their side (maybe by passing `-C` to git calls). We could also patch the nix derivation to always call git with the appropriate `-C` option. While this just moves the potential vulnerability from git to nix, it should please all people for the time being without compromising the security of all users.
