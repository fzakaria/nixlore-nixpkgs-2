From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python3Packages.nbclient` does not work: `import nbclient` fails
Date: Wed, 04 May 2022 05:47:51 +0000
Message-ID: <171493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171493
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
From a nixpkgs checkout at af911e8452bd05d40674bf603332f37480ceb03d,
```
❯ NIX_PATH=.. nix-shell -p python3Packages.nbclient

[nix-shell:~/dev/nixpkgs]$ python -c "import nbclient"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'nbclient'
```
Notably the [source](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/development/python-modules/nbclient/default.nix#L23) does not contain a `pythonImportsCheck`. Oddly however adding such a check doesn't seem to break the build...

How does one go about using/import nbclient?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout nixpkgs at af911e8452bd05d40674bf603332f37480ceb03d.
2. Enter a nix-shell with nbclient
3. Attempt to `import nbclient` from Python.

### Expected behavior
The `nbclient` module to be available for import.

### Screenshots
n/a

### Additional context
n/a

### Notify maintainers

@erictapen lsix@lancelotsix.com

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run 'nix-info -m'
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.0-1022-aws, Ubuntu, 20.04.4 LTS (Focal Fossa)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(ubuntu): `"home-manager, nixgl"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171493
