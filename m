From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tlsh output does not include the binary
Date: Tue, 08 Dec 2020 08:48:18 +0000
Message-ID: <106332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106332
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building [tlsh](https://github.com/trendmicro/tlsh) is meant to produce [both a library and an application](https://github.com/trendmicro/tlsh#executables-and-library). The [current definition](https://github.com/NixOS/nixpkgs/blob/20.09/pkgs/development/python-modules/tlsh/default.nix) only does the former.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p pythonPackages.tlsh` (or `python37Packages` etc)
2. command `tlsh` is not found
3. do something jank like `ls -R /nix/store/*python?.?-tlsh*`, confirm that the expected binary is not present.

**Expected behavior**
`tlsh` can be run as a command.

**Additional context**
Since it's both an application [and a library](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/diffoscope/default.nix#L55), I don't think the standard `buildPythonApplication` will work.

**Notify maintainers**
Erm... nobody?

**Metadata**
- system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 20.09.2161.214e71a78a9 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2161.214e71a78a9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: don't know
# a list of nixos modules affected by the problem
module: don't know
```
Diffoscope will affected if the fixed definition does not produce a library.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106332
