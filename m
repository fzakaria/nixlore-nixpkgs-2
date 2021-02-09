From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maintainers/scripts/update.nix does not work with some packages
Date: Tue, 09 Feb 2021 20:56:33 +0000
Message-ID: <112583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112583
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I noticed that maintainers/scripts/update.nix does not work with certain packages that set passthru.updateScript.
Specifically, I tried with all the ones that use unstableGitUpdater. Weirdly, only some of those are affected.

**To Reproduce**

* `nix-shell maintainers/scripts/update.nix --argstr maintainer fgaz`
* there is no "qbe" package despite it having a passthru.updateScript

**Expected behavior**

Among the packages to update, there should be "qbe" and others

**Notify maintainers**

@jtojnar

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 20.09.2642.88f00e7e12d (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2642.88f00e7e12d"`
 - channels(fgaz): `"nixpkgs-21.03pre264143.7d71001b796, stable-20.09.2642.88f00e7e12d"`
 - nixpkgs: `/home/fgaz/.nix-defexpr/channels/nixpkgs`
```
nixpkgs rev 93498b15264bb796d4ff3a08971b96847cdd9391

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - qbe
 - littlegptracker
 - lobster
 - cht-sh
# a list of nixos modules affected by the problem
module:
```
I'm updating some updateScripts so that list will become obsolete soon

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112583
