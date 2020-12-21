From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sundials: 5.3.0 -> 5.6.1
Date: Mon, 21 Dec 2020 14:37:01 +0000
Message-ID: <107286.c749005401@nixpkgs.nixlore.dev>
In-Reply-To: <107286@nixpkgs.nixlore.dev>
References: <107286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107286#issuecomment-749005401
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As is, there's some other problems when running nixpkgs-review pr 107286 from my side. I think the last force-push might have been a bit dicey:
```
$ nix-env -f /Users/mseeger/.cache/nixpkgs-review/pr-107286/nixpkgs -qaP --xml --out-path --show-trace --meta
error: --- UndefinedVarError -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-env
at: (36:9) in file: /Users/mseeger/.cache/nixpkgs-review/pr-107286/nixpkgs/pkgs/development/libraries/sundials/default.nix

    35| 
    36|   src = fetchurl {
      |         ^
    37|     url = "https://computation.llnl.gov/projects/${pname}/download/${pname}-${version}.tar.gz";

undefined variable 'fetchurl'
------------------------------------------------------------------------------------------------- show-trace --------------------------------------------------------------------------------------------------
trace: while evaluating 'makeOverridable'
at: (67:24) in file: /Users/mseeger/.cache/nixpkgs-review/pr-107286/nixpkgs/lib/customisation.nix

    66|   */
    67|   makeOverridable = f: origArgs:
      |                        ^
    68|     let

trace: from call site
at: (121:8) in file: /Users/mseeger/.cache/nixpkgs-review/pr-107286/nixpkgs/lib/customisation.nix

   120|       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
   121|     in makeOverridable f (auto // args);
      |        ^
   122| 

trace: while evaluating 'callPackageWith'
at: (117:35) in file: /Users/mseeger/.cache/nixpkgs-review/pr-107286/nixpkgs/lib/customisation.nix

   116|   */
   117|   callPackageWith = autoArgs: fn: args:
      |                                   ^
   118|     let

trace: from call site
at: (16191:14) in file: /Users/mseeger/.cache/nixpkgs-review/pr-107286/nixpkgs/pkgs/top-level/all-packages.nix

 16190| 
 16191|   sundials = callPackage ../development/libraries/sundials {
      |              ^
 16192|     python = python3;

$ git worktree prune
Traceback (most recent call last):
  File "/nix/store/vn4v02vzwq8bslsy4ifch686napfsa0j-nixpkgs-review-2.5.0/bin/.nixpkgs-review-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/vn4v02vzwq8bslsy4ifch686napfsa0j-nixpkgs-review-2.5.0/lib/python3.8/site-packages/nixpkgs_review/__init__.py", line 10, in main
    cli.main(command, args)
  File "/nix/store/vn4v02vzwq8bslsy4ifch686napfsa0j-nixpkgs-review-2.5.0/lib/python3.8/site-packages/nixpkgs_review/cli/__init__.py", line 228, in main
    args.func(args)
  File "/nix/store/vn4v02vzwq8bslsy4ifch686napfsa0j-nixpkgs-review-2.5.0/lib/python3.8/site-packages/nixpkgs_review/cli/pr.py", line 60, in pr_command
    contexts.append((pr, review.build_pr(pr)))
  File "/nix/store/vn4v02vzwq8bslsy4ifch686napfsa0j-nixpkgs-review-2.5.0/lib/python3.8/site-packages/nixpkgs_review/review.py", line 201, in build_pr
    return self.build_commit(base_rev, pr_rev)
  File "/nix/store/vn4v02vzwq8bslsy4ifch686napfsa0j-nixpkgs-review-2.5.0/lib/python3.8/site-packages/nixpkgs_review/review.py", line 155, in build_commit
    merged_packages = list_packages(str(self.worktree_dir()), check_meta=True)
  File "/nix/store/vn4v02vzwq8bslsy4ifch686napfsa0j-nixpkgs-review-2.5.0/lib/python3.8/site-packages/nixpkgs_review/review.py", line 303, in list_packages
    return parse_packages_xml(nix_env.stdout)
  File "/nix/store/vn4v02vzwq8bslsy4ifch686napfsa0j-nixpkgs-review-2.5.0/lib/python3.8/site-packages/nixpkgs_review/review.py", line 244, in parse_packages_xml
    for (event, elem) in context:
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/xml/etree/ElementTree.py", line 1233, in iterator
    root = pullparser._close_and_return_root()
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/xml/etree/ElementTree.py", line 1280, in _close_and_return_root
    root = self._parser.close()
xml.etree.ElementTree.ParseError: no element found: line 1, column 0
```
That being said, once it works I would run "nm -gU" on the binary to see if the library is mentioned there.
The path having two /nix/store/ looks very suspicious "/nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib/libsundials_ida.5.dylib"
