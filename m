From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: documentation.info.enable broken
Date: Sat, 19 Dec 2020 19:20:04 +0000
Message-ID: <107216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107216
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If I would try to use `nixos-rebuild switch`
I would get the following error
```
builder for '/nix/store/ajr7idasrl5k33y8ydscb930bmsylfm6-system-path.drv' failed with exit code 1; last 2 log lines:
created 32855 symlinks in user environment
install-info: Cannot allocate memory for gzip -d
```
that guides me to this command after trying to inspect that derivation for `install-info`
https://github.com/NixOS/nixpkgs/blob/cb312f3d03dbaf2d60e2fd3917ba2e5d41ffe631/nixos/modules/misc/documentation.nix#L245

**To Reproduce**
Steps to reproduce the behavior:
1. Rebuild switch and somehow have a setup like mine maybe?

**Expected behavior**
`install-info` would succeed.

**Additional context**
I'm using Flakes and `nixUnstable` and my own patches on top of nixpkgs
https://github.com/worldofpeace/nixpkgs/commits/deploy. I kinda doubt it would have anything to do with this, though.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.81, NixOS, 21.03.20201219.68915ca (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - nixpkgs: *useless nix store path based on e9158eca70ae59e73fae23be5d13d3fa0cfc78b4

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
:exclamation: :exclamation: :exclamation: Disclaimer. I'm still on vacation but as I'd like to use one of my machines using NixOS I thought I would open this report. At most I am willing to relay information for reproduction of the issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107216
