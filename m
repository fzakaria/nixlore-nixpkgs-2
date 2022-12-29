From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-tikz: remove hard-coding executable dep paths
Date: Thu, 29 Dec 2022 13:01:44 +0000
Message-ID: <208229.c1367303251@nixpkgs.nixlore.dev>
In-Reply-To: <208229@nixpkgs.nixlore.dev>
References: <208229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208229#issuecomment-1367303251
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea why nixpkgs-review doesn't work:
```
$ nixpkgs-review pr 208229
$ git worktree prune
Traceback (most recent call last):
  File "/nix/store/h4d9c3j94fma607xff9b2bdq51h865r8-nixpkgs-review-2.7.0/bin/.nixpkgs-review-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/h4d9c3j94fma607xff9b2bdq51h865r8-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/__init__.py", line 10, in main
    cli.main(command, args)
  File "/nix/store/h4d9c3j94fma607xff9b2bdq51h865r8-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/cli/__init__.py", line 294, in main
    return cast(str, args.func(args))
  File "/nix/store/h4d9c3j94fma607xff9b2bdq51h865r8-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/cli/pr.py", line 67, in pr_command
    contexts.append((pr, builddir.path, review.build_pr(pr)))
  File "/nix/store/h4d9c3j94fma607xff9b2bdq51h865r8-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/review.py", line 186, in build_pr
    pr = self.github_client.pull_request(pr_number)
  File "/nix/store/h4d9c3j94fma607xff9b2bdq51h865r8-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/github.py", line 70, in pull_request
    return self.get(f"repos/NixOS/nixpkgs/pulls/{number}")
  File "/nix/store/h4d9c3j94fma607xff9b2bdq51h865r8-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/github.py", line 33, in get
    return self._request(path, "GET")
  File "/nix/store/h4d9c3j94fma607xff9b2bdq51h865r8-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/github.py", line 29, in _request
    resp = urllib.request.urlopen(req)
  File "/nix/store/9srs642k875z3qdk8glapjycncf2pa51-python3-3.10.7/lib/python3.10/urllib/request.py", line 216, in urlopen
    return opener.open(url, data, timeout)
  File "/nix/store/9srs642k875z3qdk8glapjycncf2pa51-python3-3.10.7/lib/python3.10/urllib/request.py", line 525, in open
    response = meth(req, response)
  File "/nix/store/9srs642k875z3qdk8glapjycncf2pa51-python3-3.10.7/lib/python3.10/urllib/request.py", line 634, in http_response
    response = self.parent.error(
  File "/nix/store/9srs642k875z3qdk8glapjycncf2pa51-python3-3.10.7/lib/python3.10/urllib/request.py", line 563, in error
    return self._call_chain(*args)
  File "/nix/store/9srs642k875z3qdk8glapjycncf2pa51-python3-3.10.7/lib/python3.10/urllib/request.py", line 496, in _call_chain
    result = func(*args)
  File "/nix/store/9srs642k875z3qdk8glapjycncf2pa51-python3-3.10.7/lib/python3.10/urllib/request.py", line 643, in http_error_default
    raise HTTPError(req.full_url, code, msg, hdrs, fp)
urllib.error.HTTPError: HTTP Error 401: Unauthorized```
