From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: odoo qtwebkit
Date: Sat, 12 Aug 2023 00:55:00 +0000
Message-ID: <248610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248610
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `NIXPKGS_ALLOW_INSECURE=1 nix build "github:nixos/nixpkgs/nixos-unstable"#odoo --impure`

### Build log

```
error: builder for '/nix/store/h5nni8sgs8xc1lkrk7vcs3ayhc14mgck-odoo-15.0.20230317.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://nightly.odoo.com/15.0/nightly/src/odoo_15.0.20230317.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   146    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download odoo-15.0.20230317 from any mirror
       For full logs, run 'nix log /nix/store/h5nni8sgs8xc1lkrk7vcs3ayhc14mgck-odoo-15.0.20230317.drv'.
error: 1 dependencies of derivation '/nix/store/xmnaknr43ghfjh5vf6sm88xxm71q0jk2-odoo-15.0.20230317.drv' failed to build

```

### Additional context

qtwebkit is broken because of the below `preFixup` and should be fixed once #247759 lands  https://github.com/NixOS/nixpkgs/blob/b342e15e1f3851fbc6bae8df83e5ba606fdc0869/pkgs/development/libraries/qt-5/modules/qtwebkit.nix#L50-L54

odoo is broken because it looks like [upstream](https://nightly.odoo.com/15.0/nightly/src/) only archives `.tar.gz` on the first of the month, but we're trying to fetch an archive from the 17th. It looks like `.zip` is maintained for every day, so I think the simplest fix is to switch from `fetchurl` to `fetchzip`.

I can put in a PR for odoo but I don't think there's a branch currently to cleanly base it on.  I can build qtwebkit on `staging` but on `staging` odoo fails because of a python310_protobuf issue.  Trying on any other branch triggers a huge rebuild on my machine, so I'm waiting for #247759 to land and hoping whatever is wrong with python310_protobuf is resolved at that point.  Opening this issue to keep notes on what I've figured out so far so I or someone else can pick this back up after the next staging merge. 

If someone else more familiar with the branch merge schedules can suggest a good strategy for me to put a PR together earlier without having to do a massive rebuild of everything which depends on the `strip.sh` hook I'd be open to that as well.

### Notify maintainers
@abbradar @periklis @mkg20001

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
console - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.20230701.0de8605`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(larry): `""`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248610
