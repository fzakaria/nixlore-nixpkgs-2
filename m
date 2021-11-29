From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: using magic-wormhole gives "ZIP does not support timestamps before 1980"
Date: Mon, 29 Nov 2021 10:49:15 +0000
Message-ID: <147840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147840
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using magic-wormhole on unstable , I get
ZIP does not support timestamps before 1980

### Steps To Reproduce
```
nix run .#magic-wormhole send ~/.ssh      
Building zipfile..
Traceback (most recent call last):
  File "/nix/store/175q50xfvc9d6h9qpq6iz2s0nsdxk94j-python3.9-Twisted-21.7.0/lib/python3.9/site-packages/twisted/internet/defer.py", line 858, in _runCallbacks
    current.result = callback(  # type: ignore[misc]
  File "/nix/store/175q50xfvc9d6h9qpq6iz2s0nsdxk94j-python3.9-Twisted-21.7.0/lib/python3.9/site-packages/twisted/internet/defer.py", line 1751, in gotResult
    current_context.run(_inlineCallbacks, r, gen, status)
  File "/nix/store/175q50xfvc9d6h9qpq6iz2s0nsdxk94j-python3.9-Twisted-21.7.0/lib/python3.9/site-packages/twisted/internet/defer.py", line 1657, in _inlineCallbacks
    result = current_context.run(
  File "/nix/store/175q50xfvc9d6h9qpq6iz2s0nsdxk94j-python3.9-Twisted-21.7.0/lib/python3.9/site-packages/twisted/python/failure.py", line 500, in throwExceptionIntoGenerator
    return g.throw(self.type, self.value, self.tb)
--- <exception caught here> ---
  File "/nix/store/gic4b9nb8w7hfnfhf6ks8d6lr7q29f7q-python3.9-magic-wormhole-0.12.0/lib/python3.9/site-packages/wormhole/cli/cli.py", line 122, in _dispatch_command
    yield maybeDeferred(command)
  File "/nix/store/175q50xfvc9d6h9qpq6iz2s0nsdxk94j-python3.9-Twisted-21.7.0/lib/python3.9/site-packages/twisted/internet/defer.py", line 1657, in _inlineCallbacks
    result = current_context.run(
  File "/nix/store/175q50xfvc9d6h9qpq6iz2s0nsdxk94j-python3.9-Twisted-21.7.0/lib/python3.9/site-packages/twisted/python/failure.py", line 500, in throwExceptionIntoGenerator
    return g.throw(self.type, self.value, self.tb)
  File "/nix/store/gic4b9nb8w7hfnfhf6ks8d6lr7q29f7q-python3.9-magic-wormhole-0.12.0/lib/python3.9/site-packages/wormhole/cli/cmd_send.py", line 93, in go
    yield d
  File "/nix/store/175q50xfvc9d6h9qpq6iz2s0nsdxk94j-python3.9-Twisted-21.7.0/lib/python3.9/site-packages/twisted/internet/defer.py", line 1661, in _inlineCallbacks
    result = current_context.run(gen.send, result)
  File "/nix/store/gic4b9nb8w7hfnfhf6ks8d6lr7q29f7q-python3.9-magic-wormhole-0.12.0/lib/python3.9/site-packages/wormhole/cli/cmd_send.py", line 107, in _go
    offer, self._fd_to_send = self._build_offer()
  File "/nix/store/gic4b9nb8w7hfnfhf6ks8d6lr7q29f7q-python3.9-magic-wormhole-0.12.0/lib/python3.9/site-packages/wormhole/cli/cmd_send.py", line 365, in _build_offer
    zf.write(localfilename, archivename)
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/zipfile.py", line 1727, in write
    zinfo = ZipInfo.from_file(filename, arcname,
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/zipfile.py", line 517, in from_file
    zinfo = cls(arcname, date_time)
  File "/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/zipfile.py", line 361, in __init__
    raise ValueError('ZIP does not support timestamps before 1980')
builtins.ValueError: ZIP does not support timestamps before 1980
ERROR: ZIP does not support timestamps before 1980




```
### Notify maintainers

@asymmetric

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.2, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - nixpkgs: `/home/teto/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147840
