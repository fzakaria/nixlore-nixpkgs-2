From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [teleport] Use of `os.Executable()` call to detect path to the binary
Date: Mon, 26 Apr 2021 12:33:58 +0000
Message-ID: <120738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120738
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In order to be able to invoke the `tsh` command from `kubectl` teleport is using [`os.Executable()`](https://github.com/gravitational/teleport/blob/master/tool/tsh/tsh.go#L517) call.
There is a wrapper around `tsh` to bring into PATH `xdg-open`.
That means `tsh` is invoked from `kubectl` without wrapper and the browser page never opens (due to missing `xdg-open`).

**To Reproduce**
Steps to reproduce the behavior:
1. `tsh kube login <my cluster>`
2. `grep command ~/.kube/config`

**Expected behavior**
The path to the wrapper must be persisted in the `~/.kube/config`

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
[More context](https://github.com/gravitational/teleport/issues/6575)

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.0-rc8, NixOS, 21.05pre284548.1fe6ed37fd9 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(ymatsiuk): `""`
 - channels(root): `"nixos-21.05pre284548.1fe6ed37fd9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: teleport
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120738
