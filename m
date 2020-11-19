From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] awscli: 1.18.150 -> 1.18.181
Date: Thu, 19 Nov 2020 17:25:02 +0000
Message-ID: <104297.c730522363@nixpkgs.nixlore.dev>
In-Reply-To: <104297@nixpkgs.nixlore.dev>
References: <104297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104297#issuecomment-730522363
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why `nixpkgs-review pr 104297` fails:
```
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/104297/head:refs/nixpkgs-review/1
$ git worktree add /home/jluttine/.cache/nixpkgs-review/pr-104297-1/nixpkgs 4718ba1ab10d109e2383854c5c56c2c2340c00c1
Preparing worktree (detached HEAD 4718ba1ab10)
Updating files: 100% (23247/23247), done.
HEAD is now at 4718ba1ab10 ocamlPackages.ca-certs: 0.1.2 → 0.1.3
$ nix-env -f /home/jluttine/.cache/nixpkgs-review/pr-104297-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 97b08ef4c2d0163119e51f42045247991ef5af8f
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/jluttine/.cache/nixpkgs-review/pr-104297-1/nixpkgs -qaP --xml --out-path --show-trace --meta
$ git worktree prune
Traceback (most recent call last):
  File "/nix/store/x0m9wx890fj7fdg16ph94c6ifw9gjzb3-nixpkgs-review-2.4.2/bin/.nixpkgs-review-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/x0m9wx890fj7fdg16ph94c6ifw9gjzb3-nixpkgs-review-2.4.2/lib/python3.8/site-packages/nixpkgs_review/__init__.py", line 10, in main
    cli.main(command, args)
  File "/nix/store/x0m9wx890fj7fdg16ph94c6ifw9gjzb3-nixpkgs-review-2.4.2/lib/python3.8/site-packages/nixpkgs_review/cli/__init__.py", line 228, in main
    args.func(args)
  File "/nix/store/x0m9wx890fj7fdg16ph94c6ifw9gjzb3-nixpkgs-review-2.4.2/lib/python3.8/site-packages/nixpkgs_review/cli/pr.py", line 60, in pr_command
    contexts.append((pr, review.build_pr(pr)))
  File "/nix/store/x0m9wx890fj7fdg16ph94c6ifw9gjzb3-nixpkgs-review-2.4.2/lib/python3.8/site-packages/nixpkgs_review/review.py", line 185, in build_pr
    return self.build_commit(base_rev, pr_rev)
  File "/nix/store/x0m9wx890fj7fdg16ph94c6ifw9gjzb3-nixpkgs-review-2.4.2/lib/python3.8/site-packages/nixpkgs_review/review.py", line 139, in build_commit
    merged_packages = list_packages(str(self.worktree_dir()), check_meta=True)
  File "/nix/store/x0m9wx890fj7fdg16ph94c6ifw9gjzb3-nixpkgs-review-2.4.2/lib/python3.8/site-packages/nixpkgs_review/review.py", line 287, in list_packages
    return parse_packages_xml(nix_env.stdout)
  File "/nix/store/x0m9wx890fj7fdg16ph94c6ifw9gjzb3-nixpkgs-review-2.4.2/lib/python3.8/site-packages/nixpkgs_review/review.py", line 228, in parse_packages_xml
    for (event, elem) in context:
  File "/nix/store/18656kvqazm74bj7k3mdkwmdlqfyf581-python3-3.8.6/lib/python3.8/xml/etree/ElementTree.py", line 1233, in iterator
    root = pullparser._close_and_return_root()
  File "/nix/store/18656kvqazm74bj7k3mdkwmdlqfyf581-python3-3.8.6/lib/python3.8/xml/etree/ElementTree.py", line 1280, in _close_and_return_root
    root = self._parser.close()
xml.etree.ElementTree.ParseError: no element found: line 1386851, column 0
```
