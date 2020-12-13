From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-scrollbar: init at 2020-12-13
Date: Sun, 13 Dec 2020 20:30:27 +0000
Message-ID: <106824.c744064094@nixpkgs.nixlore.dev>
In-Reply-To: <106824@nixpkgs.nixlore.dev>
References: <106824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106824#issuecomment-744064094
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer @teto I tried both, but still get an error:
```bash
GITHUB_API_TOKEN=xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx ./update.py --add "dstein64/nvim-scrollview"
warning: unknown setting 'experimental-features'
656 plugins were checked
updated generated.nix
committing to nixpkgs "vimPlugins: update"
HTTP Error 404: Not Found, Retrying in 3 seconds...
HTTP Error 404: Not Found, Retrying in 6 seconds...
HTTP Error 404: Not Found, Retrying in 12 seconds...
656 plugins were checked, 1 plugin(s) could not be downloaded:

nvim-scrollview: HTTP Error 404: Not Found
Traceback (most recent call last):
  File "./update.py", line 381, in prefetch
    plugin, redirect = prefetch_plugin(owner, repo, branch, alias, cache)
  File "./update.py", line 235, in prefetch_plugin
    commit, date = repo.latest_commit()
  File "./update.py", line 67, in f_retry
    return f(*args, **kwargs)
  File "./update.py", line 112, in latest_commit
    with urllib.request.urlopen(commit_req, timeout=10) as req:
  File "/nix/store/i9lzacdfrwlj1ayw551c016s0fq71p7j-python3-3.8.6/lib/python3.8/urllib/request.py", line 222, in urlopen
    return opener.open(url, data, timeout)
  File "/nix/store/i9lzacdfrwlj1ayw551c016s0fq71p7j-python3-3.8.6/lib/python3.8/urllib/request.py", line 531, in open
    response = meth(req, response)
  File "/nix/store/i9lzacdfrwlj1ayw551c016s0fq71p7j-python3-3.8.6/lib/python3.8/urllib/request.py", line 640, in http_response
    response = self.parent.error(
  File "/nix/store/i9lzacdfrwlj1ayw551c016s0fq71p7j-python3-3.8.6/lib/python3.8/urllib/request.py", line 569, in error
    return self._call_chain(*args)
  File "/nix/store/i9lzacdfrwlj1ayw551c016s0fq71p7j-python3-3.8.6/lib/python3.8/urllib/request.py", line 502, in _call_chain
    result = func(*args)
  File "/nix/store/i9lzacdfrwlj1ayw551c016s0fq71p7j-python3-3.8.6/lib/python3.8/urllib/request.py", line 649, in http_error_default
    raise HTTPError(req.full_url, code, msg, hdrs, fp)
urllib.error.HTTPError: HTTP Error 404: Not Found
```

Btw. I double-checked the spelling of the repo and plugin, it's this one I'm trying to add: https://github.com/dstein64/nvim-scrollview
