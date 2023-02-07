From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ParaView: pvpython/pvbatch cannot import `paraview` module
Date: Tue, 07 Feb 2023 15:43:30 +0000
Message-ID: <215144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215144
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running Paraview Python scripts via `pvpython` or `pvbatch` fails with "no paraview module" error. It works in the REPL in the GUI though.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open `pvpython` REPL shell;
2. Enter and run `import paraview`;
3. `ModuleNotFoundError` exception is thrown.

In case of `pvbatch`:
1. Save `script.py` with the following contents:
```python
import paraview
```
2. Run `pvbatch script.py`.

### Expected behavior
`paraview` module should be importable.

### Additional context

Importing Numpy also fails with the same error.  Both in GUI and in `pvpython`/`pvbatch` Python 3.10.9 is used.


### Notify maintainers

@dguibert

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.9, NixOS, 22.11 (Raccoon), 22.11.2301.cff83d5032a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215144
