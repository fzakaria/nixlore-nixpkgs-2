From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: conda-shell fails to start "no such file"
Date: Tue, 23 Feb 2021 22:47:40 +0000
Message-ID: <114183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114183
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Conda fails to start with `conda-shell`
```shell
$ conda-shell
** (process:3875): ERROR **: 22:38:18.322: main: execvp(*argv, argv): No such file or directory
Trace/breakpoint trap (core dumped)

```
**To Reproduce**

Steps to reproduce the behavior:

I wish that I could give a detailed way to reproduce but I get this error on my laptop and pc with the same nixos configuration. I have a detailed `strace` if this helps with debugging.
```shell
strace conda-shell
````

[strace.txt](https://github.com/NixOS/nixpkgs/files/6032190/strace.txt)

May be related to https://github.com/NixOS/nixpkgs/issues/33106 but I checked and my home directory has no broken symlinks.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.99, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/nix/store/sbwy9hbh8cr63rwiw5bsg7d72x3aly9l-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
 - conda
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114183
