From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: revert bad update
Date: Wed, 17 Nov 2021 17:33:37 +0000
Message-ID: <146342.c971802652@nixpkgs.nixlore.dev>
In-Reply-To: <146342@nixpkgs.nixlore.dev>
References: <146342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146342#issuecomment-971802652
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to run the update script but got
```
930 plugins were checked, 3 plugin(s) could not be downloaded:

vim-lsc: The read operation timed out
Traceback (most recent call last):
  File "/home/rschuetz/devel/nixpkgs/maintainers/scripts/pluginupdate.py", line 471, in prefetch
    plugin, redirect = prefetch_plugin(pluginDesc, cache)
  File "/home/rschuetz/devel/nixpkgs/maintainers/scripts/pluginupdate.py", line 326, in prefetch_plugin
    commit, date = repo.latest_commit()
  File "/home/rschuetz/devel/nixpkgs/maintainers/scripts/pluginupdate.py", line 64, in f_retry
    return f(*args, **kwargs)
  File "/home/rschuetz/devel/nixpkgs/maintainers/scripts/pluginupdate.py", line 126, in latest_commit
    xml = req.read()
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/http/client.py", line 466, in read
    return self._readall_chunked()
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/http/client.py", line 576, in _readall_chunked
    value.append(self._safe_read(chunk_left))
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/http/client.py", line 613, in _safe_read
    data = self.fp.read(amt)
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/socket.py", line 704, in readinto
    return self._sock.recv_into(b)
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/ssl.py", line 1241, in recv_into
    return self.read(nbytes, buffer)
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/ssl.py", line 1099, in read
    return self._sslobj.read(len, buffer)
socket.timeout: The read operation timed out
neosnippet-snippets: The read operation timed out
Traceback (most recent call last):
  File "/home/rschuetz/devel/nixpkgs/maintainers/scripts/pluginupdate.py", line 471, in prefetch
    plugin, redirect = prefetch_plugin(pluginDesc, cache)
  File "/home/rschuetz/devel/nixpkgs/maintainers/scripts/pluginupdate.py", line 326, in prefetch_plugin
    commit, date = repo.latest_commit()
  File "/home/rschuetz/devel/nixpkgs/maintainers/scripts/pluginupdate.py", line 64, in f_retry
    return f(*args, **kwargs)
  File "/home/rschuetz/devel/nixpkgs/maintainers/scripts/pluginupdate.py", line 124, in latest_commit
    with urllib.request.urlopen(commit_req, timeout=10) as req:
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/urllib/request.py", line 214, in urlopen
    return opener.open(url, data, timeout)
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/urllib/request.py", line 517, in open
    response = self._open(req, data)
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/urllib/request.py", line 534, in _open
    result = self._call_chain(self.handle_open, protocol, protocol +
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/urllib/request.py", line 494, in _call_chain
    result = func(*args)
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/urllib/request.py", line 1389, in https_open
    return self.do_open(http.client.HTTPSConnection, req,
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/urllib/request.py", line 1350, in do_open
    r = h.getresponse()
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/http/client.py", line 1349, in getresponse
    response.begin()
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/http/client.py", line 316, in begin
    version, status, reason = self._read_status()
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/http/client.py", line 277, in _read_status
    line = str(self.fp.readline(_MAXLINE + 1), "iso-8859-1")
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/socket.py", line 704, in readinto
    return self._sock.recv_into(b)
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/ssl.py", line 1241, in recv_into
    return self.read(nbytes, buffer)
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/ssl.py", line 1099, in read
    return self._sslobj.read(len, buffer)
socket.timeout: The read operation timed out
targets.vim: The read operation timed out
Traceback (most recent call last):
  File "/home/rschuetz/devel/nixpkgs/maintainers/scripts/pluginupdate.py", line 471, in prefetch
    plugin, redirect = prefetch_plugin(pluginDesc, cache)
  File "/home/rschuetz/devel/nixpkgs/maintainers/scripts/pluginupdate.py", line 326, in prefetch_plugin
    commit, date = repo.latest_commit()
  File "/home/rschuetz/devel/nixpkgs/maintainers/scripts/pluginupdate.py", line 64, in f_retry
    return f(*args, **kwargs)
  File "/home/rschuetz/devel/nixpkgs/maintainers/scripts/pluginupdate.py", line 124, in latest_commit
    with urllib.request.urlopen(commit_req, timeout=10) as req:
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/urllib/request.py", line 214, in urlopen
    return opener.open(url, data, timeout)
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/urllib/request.py", line 517, in open
    response = self._open(req, data)
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/urllib/request.py", line 534, in _open
    result = self._call_chain(self.handle_open, protocol, protocol +
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/urllib/request.py", line 494, in _call_chain
    result = func(*args)
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/urllib/request.py", line 1389, in https_open
    return self.do_open(http.client.HTTPSConnection, req,
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/urllib/request.py", line 1350, in do_open
    r = h.getresponse()
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/http/client.py", line 1349, in getresponse
    response.begin()
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/http/client.py", line 316, in begin
    version, status, reason = self._read_status()
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/http/client.py", line 277, in _read_status
    line = str(self.fp.readline(_MAXLINE + 1), "iso-8859-1")
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/socket.py", line 704, in readinto
    return self._sock.recv_into(b)
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/ssl.py", line 1241, in recv_into
    return self.read(nbytes, buffer)
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/ssl.py", line 1099, in read
    return self._sslobj.read(len, buffer)
socket.timeout: The read operation timed out
```
`generated.nix` was left unmodified
