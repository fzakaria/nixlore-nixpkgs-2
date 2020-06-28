From: "Patagonicus" <Patagonicus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pytest_xdist breaks tests for bash-completion on armv7l
Date: Sun, 28 Jun 2020 07:58:39 +0000
Message-ID: <91706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91706
X-GitHub-Login: Patagonicus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to install the bash-completion package on armv7l fails due to multiple test failures. This seems to be caused by a85b07cbcb7a034bc07dda3642bc68fe621a63ec as reverting that commit makes the tests pass.

Build log at commit 22a81aa5fc15b2d41b12f7160a71cd4a9f3c3fa1 (nixos-unstable when I was testing): http://sprunge.us/Q9an7c
Build log at the same commit after `git revert a85b07cbcb7a034bc07dda3642bc68fe621a63ec`: http://sprunge.us/lJTzhY

**To Reproduce**
`nix-shell -p bash-completion`

**Expected behavior**
Build succeeds.

**Screenshots**
N/A

**Additional context**
I'm running this on an Odroid HC2 machine, so native armv7l, not armv7l on AArch64 or something like that.

Without xdist the tests take considerably longer to run. Maybe using xdist can be made conditional on the architecture?

**Notify maintainers**

@andir  who introduced the usage of xdist for the tests
@peti @xfix

**Metadata**
 - system: `"armv7l-linux"`
 - host os: `Linux 5.4.33, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre231796.22a81aa5fc1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: bash-completion
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91706
