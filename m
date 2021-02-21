From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `partition-manager` and `kpmcore` failed to build on master
Date: Sun, 21 Feb 2021 19:48:57 +0000
Message-ID: <113942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113942
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`partition-manager` and `kpmcore` failed to build on current master (92b1ef601c9a5032e877e09c52085978b2b56a9c).
(The former depends on the latter.)

Build log:
https://gist.github.com/oxalica/ca028f49640e911757dac37f474c4125

**To Reproduce**
Steps to reproduce the behavior:
1. Checkout nixpkgs master.
2. `nix build .\#partition-manager -L` (or  `nix build .\#libsForQt5.kpmcore -L`)
3. See the build error.

**Expected behavior**
It builds.

**Notify maintainers**

@peterhoeg

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.97, NixOS, 21.05.20210216.64b4617 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"nixos-21.03pre257339.83cbad92d73"`
 - channels(oxa): `"rust-overlay, home-manager, mozilla"`
 - nixpkgs: `/nix/store/fzx8mnbpbg2qjcac4958ni7xva0wsbyj-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - partition-manager
  - libsForQt5.kpmcore
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113942
