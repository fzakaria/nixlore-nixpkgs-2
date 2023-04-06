From: "Brawl345" <Brawl345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blackd not working: "aiohttp dependency is not installed"
Date: Thu, 06 Apr 2023 12:48:37 +0000
Message-ID: <224991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224991
X-GitHub-Login: Brawl345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Python formatter "black" has a daemon binary called "blackd" that doesn't run. Seems like this was an issue in 2019 before: #53890

I am on macOS aarch64.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#black`
2. `blackd`
3. Error is shown:
```
Traceback (most recent call last):
  File "/nix/store/966nkwsm9yl7sdk7r2m5mrp37y1vlpmn-python3.10-black-23.1.0/bin/.blackd-wrapped", line 6, in <module>
    from blackd import patched_main
  File "/nix/store/966nkwsm9yl7sdk7r2m5mrp37y1vlpmn-python3.10-black-23.1.0/lib/python3.10/site-packages/blackd/__init__.py", line 14, in <module>
    raise ImportError(
ImportError: aiohttp dependency is not installed: No module named 'aiohttp'. Please re-install black with the '[d]' extra install to obtain aiohttp_cors: `pip install black[d]`
```
### Expected behavior
Black daemon should run

### Notify maintainers

Should be @sveitser or @autophagy?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/w31p8y3w048ijfxc6ikg6hg2clb45hk4-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224991
