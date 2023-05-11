From: "nat-418" <nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vimPlugins: add wiki.nvim, wiki-ft.nvim, etc.
Date: Thu, 11 May 2023 11:11:00 +0000
Message-ID: <231180.c1543800110@nixpkgs.nixlore.dev>
In-Reply-To: <231180@nixpkgs.nixlore.dev>
References: <231180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231180#issuecomment-1543800110
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please use the update script to add these plugins
> 
> ```shell
> pkgs/applications/editors/vim/plugins/update.py add lervag/wiki-ft.vim lervag/wiki.vim ...
> ```
> 
> also a few of the plugins you tried to add are already packaged

Sorry about the duplicates. I will open a new PR without them. Multiple arguments to `add` always results in 404 errors for me:

```txt
path is '/nix/store/5ykha5lvnmsqsf5vi1vbs722772fksc1-6ba29dbfdba56315829b06d8bafba71f07bf9fe5.tar.gz'
committing to nixpkgs "vimPlugins.wiki-vim: init at 2023-05-10"
HTTP Error 404: Not Found, Retrying in 3 seconds...
^CTraceback (most recent call last):
  File "/.../nixpkgs/maintainers/scripts/pluginupdate.py", line 68, in f_retry
    return f(*args, **kwargs)
  File "/.../nixpkgs/maintainers/scripts/pluginupdate.py", line 190, in latest_commit
    with urllib.request.urlopen(commit_req, timeout=10) as req:
  File "/nix/store/ysd0w2ffcn21snv39770gna78wcf524j-python3-3.10.11/lib/python3.10/urllib/request.py", line 216, in urlopen
    return opener.open(url, data, timeout)
  File "/nix/store/ysd0w2ffcn21snv39770gna78wcf524j-python3-3.10.11/lib/python3.10/urllib/request.py", line 525, in open
    response = meth(req, response)
  File "/nix/store/ysd0w2ffcn21snv39770gna78wcf524j-python3-3.10.11/lib/python3.10/urllib/request.py", line 634, in http_response
    response = self.parent.error(
  File "/nix/store/ysd0w2ffcn21snv39770gna78wcf524j-python3-3.10.11/lib/python3.10/urllib/request.py", line 563, in error
    return self._call_chain(*args)
  File "/nix/store/ysd0w2ffcn21snv39770gna78wcf524j-python3-3.10.11/lib/python3.10/urllib/request.py", line 496, in _call_chain
    result = func(*args)
  File "/nix/store/ysd0w2ffcn21snv39770gna78wcf524j-python3-3.10.11/lib/python3.10/urllib/request.py", line 643, in http_error_default
    raise HTTPError(req.full_url, code, msg, hdrs, fp)
urllib.error.HTTPError: HTTP Error 404: Not Found
```
