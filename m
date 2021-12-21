From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pomerium: 0.14.7 -> 0.15.7
Date: Tue, 21 Dec 2021 21:32:21 +0000
Message-ID: <138359.c999107691@nixpkgs.nixlore.dev>
In-Reply-To: <138359@nixpkgs.nixlore.dev>
References: <138359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138359#issuecomment-999107691
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have flakes enabled maybe you can reproduce. Or you know what's wrong: This is the full output (german unfortunately)
```
nix run github:NixOS/nixpkgs#nixpkgs-review pr 138359
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/138359/head:refs/nixpkgs-review/1
Von https://github.com/NixOS/nixpkgs
   d4a497382be..741de109d34  master     -> refs/nixpkgs-review/0
$ git worktree add /home/moritz/.cache/nixpkgs-review/pr-138359-5/nixpkgs 741de109d34f6cc8c1c6d6b0aee2599cff689e4b
Bereite Arbeitsverzeichnis vor (losgelöster HEAD 741de109d34)
Aktualisiere Dateien: 100% (29344/29344), fertig.
HEAD ist jetzt bei 741de109d34 Merge pull request #151593 from fabaff/bump-checkov
$ git merge --no-commit --no-ff 74560e35e5c8ada70bb170be352d8996160f7be3
automatischer Merge von pkgs/top-level/all-packages.nix
Automatischer Merge abgeschlossen; halte, wie gewünscht, vor dem Commit an
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/moritz/.cache/nixpkgs-review/pr-138359-5/build.nix
error: builder for '/nix/store/bwyb5wshj1dycfc0wisnxmv1x49x9i1r-review-shell.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > patching sources
       > configuring
       > gn flags:
       > ERROR Can't find source root.
       > I could not find a ".gn" file in the current directory or any parent,
       > and the --root command-line argument was not specified.
       For full logs, run 'nix log /nix/store/bwyb5wshj1dycfc0wisnxmv1x49x9i1r-review-shell.drv'.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/138359

3 packages built:
envoy gn1924 pomerium

$ nix-shell /home/moritz/.cache/nixpkgs-review/pr-138359-5/shell.nix
```
