From: "bjorn" <bjorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] qtcreator: 5.0.3 -> 9.0.1
Date: Fri, 03 Feb 2023 10:13:41 +0000
Message-ID: <189504.c1415595936@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504#issuecomment-1415595936
X-GitHub-Login: bjorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm getting the following error trying to use `nixpkgs-review`:
```
[nix-shell:~/playground/nixpkgs]$ nixpkgs-review pr 189504
$ git worktree prune
Traceback (most recent call last):
  File "/nix/store/28x296plr3khwyi163wgbyw77kw50v26-nixpkgs-review-2.8.0/bin/.nixpkgs-review-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/28x296plr3khwyi163wgbyw77kw50v26-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/__init__.py", line 10, in main
    cli.main(command, args)
  File "/nix/store/28x296plr3khwyi163wgbyw77kw50v26-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/cli/__init__.py", line 301, in main
    return cast(str, args.func(args))
  File "/nix/store/28x296plr3khwyi163wgbyw77kw50v26-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/cli/pr.py", line 68, in pr_command
    contexts.append((pr, builddir.path, review.build_pr(pr)))
  File "/nix/store/28x296plr3khwyi163wgbyw77kw50v26-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/review.py", line 199, in build_pr
    pr = self.github_client.pull_request(pr_number)
  File "/nix/store/28x296plr3khwyi163wgbyw77kw50v26-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/github.py", line 70, in pull_request
    return self.get(f"repos/NixOS/nixpkgs/pulls/{number}")
  File "/nix/store/28x296plr3khwyi163wgbyw77kw50v26-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/github.py", line 33, in get
    return self._request(path, "GET")
  File "/nix/store/28x296plr3khwyi163wgbyw77kw50v26-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/github.py", line 29, in _request
    resp = urllib.request.urlopen(req)
  File "/nix/store/sp5x6s8n36gjlwck74xhj1i61p66vcpa-python3-3.10.9/lib/python3.10/urllib/request.py", line 216, in urlopen
    return opener.open(url, data, timeout)
  File "/nix/store/sp5x6s8n36gjlwck74xhj1i61p66vcpa-python3-3.10.9/lib/python3.10/urllib/request.py", line 525, in open
    response = meth(req, response)
  File "/nix/store/sp5x6s8n36gjlwck74xhj1i61p66vcpa-python3-3.10.9/lib/python3.10/urllib/request.py", line 634, in http_response
    response = self.parent.error(
  File "/nix/store/sp5x6s8n36gjlwck74xhj1i61p66vcpa-python3-3.10.9/lib/python3.10/urllib/request.py", line 563, in error
    return self._call_chain(*args)
  File "/nix/store/sp5x6s8n36gjlwck74xhj1i61p66vcpa-python3-3.10.9/lib/python3.10/urllib/request.py", line 496, in _call_chain
    result = func(*args)
  File "/nix/store/sp5x6s8n36gjlwck74xhj1i61p66vcpa-python3-3.10.9/lib/python3.10/urllib/request.py", line 643, in http_error_default
    raise HTTPError(req.full_url, code, msg, hdrs, fp)
urllib.error.HTTPError: HTTP Error 401: Unauthorized
```
Btw, it seems the update from 8.0.1 to 9.0.1 is still only on your beta branch and not on this PR.
