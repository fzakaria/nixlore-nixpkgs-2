From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.ms-vscode.cpptools is missing
Date: Tue, 24 Nov 2020 16:39:56 +0000
Message-ID: <104783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104783
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`vscode-extensions.ms-vscode.cpptools` no longer exists on unstable channel.

**To Reproduce**
Steps to reproduce the behavior:
```
$ nix-shell -p vscode-extensions.ms-vscode.cpptools 
error: attribute 'cpptools' missing, at (string):1:94
```
**Expected behavior**
nix shell is spawned

**Additional context**
Commit 5931f86 is where it started. Moving `Go` appears to have clobbered the rest of the set.
```
$ git checkout 9bc146db92e615cbb92362d8ac2390edfccab03b
$ nix repl .
nix-repl> builtins.attrNames vscode-extensions.ms-vscode
[ "Go" "cpptools" "recurseForDerivations" ]
```
```
$ git checkout 5931f86233c0285e23249d01cd4c51b14991b95e
$ nix repl .
nix-repl> builtins.attrNames vscode-extensions.ms-vscode
[ "Go" ]
```
**Notify maintainers**

@priegger @jonringer

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.8, NixOS, 21.03pre253060.a322b32e9d7 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"sconfig, nixos-21.03pre253635.2247d824fe0"`
 - channels(sean): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
    vscode-extensions.ms-vscode
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104783
