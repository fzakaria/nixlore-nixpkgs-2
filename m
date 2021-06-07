From: "ianthehenry" <ianthehenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env -i python3 is different than nix-env -iA nixpkgs.python3
Date: Mon, 07 Jun 2021 02:26:33 +0000
Message-ID: <126036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126036
X-GitHub-Login: ianthehenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There are multiple derivations named `python3`, and none of them specify an explicit priority.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-env -i python3`
2. Observe Nix trying to install `python3-3.10.0a5`

**Expected behavior**
Nix should install `python3-3.8.9`, the current version specified by `nixpkgs.python3`.

**Additional context**
This is sort of *subjectively* a bug. This is a weird gotcha for new Nix users, who could also hit this issue by running `nix-env -u` after running `nix-env -iA nixpkgs.python3`.

It is currently the case that `python3-3.10.0a5` does not build. This is sort of fortunate, because it makes it obvious that something is wrong here, and otherwise people could silently install the "wrong" version of Python.

**Notify maintainers**
@FRidh 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.5.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(ian): `"nixpkgs-21.11pre294098.4df31757808"`
 - nixpkgs: `/Users/ian/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126036
