From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emacsPackages.tree-sitter: fix grammar/native executor
Date: Sat, 23 Apr 2022 15:42:07 +0000
Message-ID: <150239.c1107522981@nixpkgs.nixlore.dev>
In-Reply-To: <150239@nixpkgs.nixlore.dev>
References: <150239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150239#issuecomment-1107522981
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have done quite a bit of updates here, the last commit is of particular interest I think (the one using nixpkgs for grammars):
- Minor touchups such as removing `with` and `rec`
- Adding an update script for `tsc`
- Use `tree-sitter-langs` from Melpa Stable
- And the big one: Use grammars from Nixpkgs rather than the precompiled upstream ones

The big one here is the more questionable one, but also what I think might be the most powerful one since upstream doesn't have support for `aarch64`, or it seems, user customizable grammars.
It's also not in the spirit of Nixpkgs to download binaries where we have an option to not do so, practical reasons aside.

For now this is just a static list in the expression, but this could potentially be something that a user of a package would add through some means like:
``` nix
emacs.pkgs.withPackages(epkgs: [
  epkgs.tree-sitter-langs.withGrammars(grammars: [
    grammars.tree-sitter-foo
  ])
])
```

I've only been doing some very basic testing since I'm not already a tree-sitter user and it doesn't seem to break anything apart from the few languages where we don't seem to have packages yet. It would be fantastic if someone who is could test all of my changes to this PR and report back.
