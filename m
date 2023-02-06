From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Providing Nix / TeXLive dependencies with a custom LaTeX package
Date: Mon, 06 Feb 2023 21:08:07 +0000
Message-ID: <213632.c1419757678@nixpkgs.nixlore.dev>
In-Reply-To: <213632@nixpkgs.nixlore.dev>
References: <213632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213632#issuecomment-1419757678
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're welcome :smile: 

That's merging the list of all the derivations the dependencies are expecting. So for example `memoir.pkgs` is a list of derivations which memoir needs to function. This snippet creates a list with your derviation in it then goes through all the dependencies, extracts their requirements, and then appends them.

So that bit there is the same as saying
```nix
[pkg] ++ memoir.pkgs ++ biber.pkgs ++ biblatex.pkgs
```
it just generalizes better.
