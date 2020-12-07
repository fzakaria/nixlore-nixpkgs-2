From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lens-vim: init at 2020-04-24
Date: Mon, 07 Dec 2020 01:52:28 +0000
Message-ID: <105810.c739616377@nixpkgs.nixlore.dev>
In-Reply-To: <105810@nixpkgs.nixlore.dev>
References: <105810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105810#issuecomment-739616377
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> weird thing:
> 
> ```
> ❯ GITHUB_API_TOKEN=[xx] ./update.py --add "camspiers/lens.vim"
> HTTP Error 404: Not Found, Retrying in 3 seconds...
> HTTP Error 404: Not Found, Retrying in 6 seconds...
> HTTP Error 404: Not Found, Retrying in 12 seconds...
> 653 plugins were checked, 1 plugin(s) could not be downloaded:
> 
> vim-slime: HTTP Error 404: Not Found
> Traceback (most recent call last):
>   File "./update.py", line 381, in prefetch
>     plugin, redirect = prefetch_plugin(owner, repo, branch, alias, cache)
>   File "./update.py", line 235, in prefetch_plugin
>     commit, date = repo.latest_commit()
>   File "./update.py", line 67, in f_retry
>     return f(*args, **kwargs)
>   File "./update.py", line 112, in latest_commit
>     with urllib.request.urlopen(commit_req, timeout=10) as req:
>   File "/nix/store/5aq2ix4vmk8bxs20ddqi48vc4bnk8zr5-python3-3.8.6/lib/python3.8/urllib/request.py", line 222, in urlopen
>     return opener.open(url, data, timeout)
>   File "/nix/store/5aq2ix4vmk8bxs20ddqi48vc4bnk8zr5-python3-3.8.6/lib/python3.8/urllib/request.py", line 531, in open
>     response = meth(req, response)
>   File "/nix/store/5aq2ix4vmk8bxs20ddqi48vc4bnk8zr5-python3-3.8.6/lib/python3.8/urllib/request.py", line 640, in http_response
>     response = self.parent.error(
>   File "/nix/store/5aq2ix4vmk8bxs20ddqi48vc4bnk8zr5-python3-3.8.6/lib/python3.8/urllib/request.py", line 569, in error
>     return self._call_chain(*args)
>   File "/nix/store/5aq2ix4vmk8bxs20ddqi48vc4bnk8zr5-python3-3.8.6/lib/python3.8/urllib/request.py", line 502, in _call_chain
>     result = func(*args)
>   File "/nix/store/5aq2ix4vmk8bxs20ddqi48vc4bnk8zr5-python3-3.8.6/lib/python3.8/urllib/request.py", line 649, in http_error_default
>     raise HTTPError(req.full_url, code, msg, hdrs, fp)
> urllib.error.HTTPError: HTTP Error 404: Not Found
> ```

fixed in #106126
