From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs26 is in fact emacs27
Date: Thu, 20 Aug 2020 21:59:05 +0000
Message-ID: <95876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95876
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Package called `emacs26` is in fact `emacs27`. This seems to be caused by https://github.com/NixOS/nixpkgs/pull/95169. This might be a problem because some packages are not yet available for newer version so this can break workflow for many of users.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p emacs26 --pure`
2. `emacs --version`

```
GNU Emacs 27.1
Copyright (C) 2020 Free Software Foundation, Inc.
GNU Emacs comes with ABSOLUTELY NO WARRANTY.
You may redistribute copies of GNU Emacs
under the terms of the GNU General Public License.
For more information about these matters, see the file named COPYING.
```

**Expected behavior**
`emacs26` should be `Emacs 26`

**Notify maintainers**
@adisbladis
 
**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.136, NixOS, 20.09pre239228.bd0e645f024 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre239228.bd0e645f024, nixos-hardware"`
 - channels(marek): `"nixos-20.03pre212208.8130f3c1c2b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: emacs26
# a list of nixos modules affected by the problem
module: 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95876
