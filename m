From: "andrew222651" <andrew222651@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xonsh adds unwanted entries to PATH
Date: Sun, 13 Aug 2023 21:44:02 +0000
Message-ID: <248978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248978
X-GitHub-Login: andrew222651
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using xonsh in a `nix-shell` environment can override the Python interpreter, which is a problem if the environment is supposed to use a specific one.

### Steps To Reproduce
```bash
sudo docker run -ti --rm nixos/nix bash
nix-channel --update
```
Then create `shell.nix` containing
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  packages = [
    (pkgs.python311.withPackages (ps: [
      ps.requests
    ]))
    pkgs.xonsh
  ];
}
```
Then inside xonsh, a different Python interpreter is used:
```bash
nix-shell
xonsh
python -c "import requests"  # -> ModuleNotFoundError: No module named 'requests'
```
### Expected behavior
Running xonsh should not modify the `PATH` such that a different `python` executable is used. In the above, when we run `python` we should get the `requests` library.

### Workarounds

Running `$PATH.pop(0)` removes the problematic PATH entry but this is pretty hacky.

### Notify maintainers

@vrthra

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.35`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248978
