From: "yaymukund" <yaymukund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: Pin zeroconf dependency to 0.31
Date: Sun, 25 Jul 2021 13:41:53 +0000
Message-ID: <131477.c886203956@nixpkgs.nixlore.dev>
In-Reply-To: <131477@nixpkgs.nixlore.dev>
References: <131477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131477#issuecomment-886203956
X-GitHub-Login: yaymukund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this using `sudo nixos-rebuild test -I nixpkgs=<path/to/local/nixpkgs> --fast`. My local configuration.nix has `calibre` in `systemPackages`.

I tried `nixpkgs-review pr 131477` as per the instructions but it errored with:
```
Traceback (most recent call last):
  File "/nix/store/lrz7786xlj8vc9hkhf4v6w7d36hfrvk2-nixpkgs-review-2.6.1/bin/.nixpkgs-review-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/lrz7786xlj8vc9hkhf4v6w7d36hfrvk2-nixpkgs-review-2.6.1/lib/python3.9/site-packages/nixpkgs_review/__init__.py", line 10, in main
    cli.main(command, args)
  File "/nix/store/lrz7786xlj8vc9hkhf4v6w7d36hfrvk2-nixpkgs-review-2.6.1/lib/python3.9/site-packages/nixpkgs_review/cli/__init__.py", line 262, in main
    return cast(str, args.func(args))
  File "/nix/store/lrz7786xlj8vc9hkhf4v6w7d36hfrvk2-nixpkgs-review-2.6.1/lib/python3.9/site-packages/nixpkgs_review/cli/pr.py", line 65, in pr_command
    contexts.append((pr, builddir.path, review.build_pr(pr)))
  File "/nix/store/lrz7786xlj8vc9hkhf4v6w7d36hfrvk2-nixpkgs-review-2.6.1/lib/python3.9/site-packages/nixpkgs_review/review.py", line 222, in build_pr
    return self.build_commit(base_rev, pr_rev)
  File "/nix/store/lrz7786xlj8vc9hkhf4v6w7d36hfrvk2-nixpkgs-review-2.6.1/lib/python3.9/site-packages/nixpkgs_review/review.py", line 167, in build_commit
    merged_packages = list_packages(
  File "/nix/store/lrz7786xlj8vc9hkhf4v6w7d36hfrvk2-nixpkgs-review-2.6.1/lib/python3.9/site-packages/nixpkgs_review/review.py", line 330, in list_packages
    return parse_packages_xml(f)
  File "/nix/store/lrz7786xlj8vc9hkhf4v6w7d36hfrvk2-nixpkgs-review-2.6.1/lib/python3.9/site-packages/nixpkgs_review/review.py", line 297, in parse_packages_xml
    values = (e.attrib["value"] for e in elem.getchildren())
AttributeError: 'xml.etree.ElementTree.Element' object has no attribute 'getchildren'
```
I *think* this is an issue with the nixpkgs-review script (or my python setup) rather than the changes in this PR, but I am not sure.
