From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python 3.7: python venv fails in shellHook
Date: Fri, 29 Jan 2021 09:42:22 +0000
Message-ID: <111136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111136
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
$ nix-shell
Error: Command '['/home/hello/project/.venv/bin/python3.7', '-Im', 'ensurepip', '--upgrade', '--default-pip']' returned non-zero exit status 1.
bash: .venv/bin/activate: No such file or directory
```
**To Reproduce**

`shell.nix`
```nix
let
  pkgs = import <nixpkgs> {};

  python-env = pkgs.python37.withPackages (pp: with pp; [ wheel cython ]);
in
pkgs.mkShell {
  buildInputs = [
    python-env
  ];

  shellHook = ''
    [[ -d .venv ]] || ${python-env}/bin/python -m venv .venv
    source .venv/bin/activate
  '';
}
```
```
$ nix-shell
```
**Expected behavior**
The venv should be created without issues.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.92, NixOS, 21.03pre265961.891f607d530 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(theo): `"home-manager"`
 - channels(root): `"nixos-21.03pre265961.891f607d530"`
 - channels(arsleust): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111136
