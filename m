From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Sun, 01 Oct 2023 17:50:23 +0000
Message-ID: <257452.c1742151826@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1742151826
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to do a nix-review PR run on my linux box, and it failed with a syntax error:

syntax error, unexpected DOLLAR_CURLY, expecting ';', at /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/pkgs/development/compilers/cudatoolkit/redist/extension.nix:92:65
```
error: while evaluating anonymous function at /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/customisation.nix:82:32, called from /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/pkgs/top-level/all-packages.nix:15554:20:
while evaluating 'makeOverridable' at /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/customisation.nix:72:24, called from /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/customisation.nix:82:41:
while evaluating anonymous function at /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/pkgs/applications/science/misc/colmap/default.nix:1:1, called from /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/customisation.nix:74:16:
while evaluating 'recurseIntoAttrs' at /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/attrsets.nix:1018:5, called from /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/pkgs/top-level/all-packages.nix:7276:18:
while evaluating 'callPackageWith' at /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/customisation.nix:122:35, called from /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/pkgs/top-level/all-packages.nix:7266:23:
while evaluating 'makeOverridable' at /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/customisation.nix:72:24, called from /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/customisation.nix:173:34:
while evaluating anonymous function at /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/pkgs/top-level/cuda-packages.nix:1:1, called from /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/customisation.nix:74:16:
while evaluating 'overrideScope' at /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/customisation.nix:272:27, called from /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/pkgs/top-level/cuda-packages.nix:75:5:
while evaluating 'makeScope' at /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/customisation.nix:268:25, called from /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/customisation.nix:272:30:
while evaluating 'extends' at /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/fixed-points.nix:91:24, called from /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/customisation.nix:269:16:
while evaluating 'composeExtensions' at /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/fixed-points.nix:99:18, called from /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/fixed-points.nix:91:67:
while evaluating 'composeExtensions' at /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/fixed-points.nix:99:18, called from /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/fixed-points.nix:102:22:
while evaluating 'composeExtensions' at /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/fixed-points.nix:99:18, called from /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/lib/fixed-points.nix:102:22:
syntax error, unexpected DOLLAR_CURLY, expecting ';', at /home/dave/.cache/nixpkgs-review/pr-257452-2/nixpkgs/pkgs/development/compilers/cudatoolkit/redist/extension.nix:92:65
$ git worktree prune
Traceback (most recent call last):
  File "/nix/store/y65klixc4d0pbab8mw5caw280w72620l-nixpkgs-review-2.4.2/bin/.nixpkgs-review-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/y65klixc4d0pbab8mw5caw280w72620l-nixpkgs-review-2.4.2/lib/python3.8/site-packages/nixpkgs_review/__init__.py", line 10, in main
    cli.main(command, args)
  File "/nix/store/y65klixc4d0pbab8mw5caw280w72620l-nixpkgs-review-2.4.2/lib/python3.8/site-packages/nixpkgs_review/cli/__init__.py", line 228, in main
    args.func(args)
  File "/nix/store/y65klixc4d0pbab8mw5caw280w72620l-nixpkgs-review-2.4.2/lib/python3.8/site-packages/nixpkgs_review/cli/pr.py", line 60, in pr_command
    contexts.append((pr, review.build_pr(pr)))
  File "/nix/store/y65klixc4d0pbab8mw5caw280w72620l-nixpkgs-review-2.4.2/lib/python3.8/site-packages/nixpkgs_review/review.py", line 185, in build_pr
    return self.build_commit(base_rev, pr_rev)
  File "/nix/store/y65klixc4d0pbab8mw5caw280w72620l-nixpkgs-review-2.4.2/lib/python3.8/site-packages/nixpkgs_review/review.py", line 132, in build_commit
    base_packages = list_packages(str(self.worktree_dir()))
  File "/nix/store/y65klixc4d0pbab8mw5caw280w72620l-nixpkgs-review-2.4.2/lib/python3.8/site-packages/nixpkgs_review/review.py", line 287, in list_packages
    return parse_packages_xml(nix_env.stdout)
  File "/nix/store/y65klixc4d0pbab8mw5caw280w72620l-nixpkgs-review-2.4.2/lib/python3.8/site-packages/nixpkgs_review/review.py", line 228, in parse_packages_xml
    for (event, elem) in context:
  File "/nix/store/qy5z9gcld7dljm4i5hj3z8a9l6p37y81-python3-3.8.8/lib/python3.8/xml/etree/ElementTree.py", line 1233, in iterator
    root = pullparser._close_and_return_root()
  File "/nix/store/qy5z9gcld7dljm4i5hj3z8a9l6p37y81-python3-3.8.8/lib/python3.8/xml/etree/ElementTree.py", line 1280, in _close_and_return_root
    root = self._parser.close()
xml.etree.ElementTree.ParseError: no element found: line 1, column 0
```
Looks unrelated to this PR, so either something's broken with my system, or maybe the PR needs a pull --rebase onto master to pick up an unrelated fix?

EDIT: the cudatoolkit package hasn't changed in 2 months, so almost certainly something broken with my system and not the PR. I'll keep poking at it.

EDIT2: figured it out, I was running an ancient nixpkgs-review somehow. Modern nixpkgs-review is burning cores now, hopefully will have results soon.
