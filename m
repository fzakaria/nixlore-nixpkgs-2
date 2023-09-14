From: "stbuehler" <stbuehler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env installs additional outputs, but doesn't symlink them, so gc immediately drops them again
Date: Thu, 14 Sep 2023 22:50:24 +0000
Message-ID: <255195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255195
X-GitHub-Login: stbuehler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`nix-env` installs outputs that it doesn't actually use, and `nix-store --gc` removes them again.

This means a "install+update / gc" combo isn't idempotent if there aren't any updates.

### Steps To Reproduce
Steps to reproduce the behavior:
1. As I'm on debian stable, make sure to run the latest binaries:

```console
root@host:~# nix-channel --list; nix-channel --update
nixpkgs https://nixos.org/channels/nixpkgs-unstable
unpacking channels...
root@host:~nix-shell -p nix
these 3 paths will be fetched (1.65 MiB download, 3.93 MiB unpacked):
  /nix/store/87s0xncm1q94wxfma5iic506zxjj8h4z-bash-interactive-5.2-p15-info
  /nix/store/9fxqcjkccfid5r5ng3d132i7ns968k49-bash-interactive-5.2-p15-doc
  /nix/store/da9nic2c9k2xwgkar134nqdgxra6gcm9-bash-interactive-5.2-p15-debug
copying path '/nix/store/da9nic2c9k2xwgkar134nqdgxra6gcm9-bash-interactive-5.2-p15-debug' from 'https://cache.nixos.org'...
copying path '/nix/store/9fxqcjkccfid5r5ng3d132i7ns968k49-bash-interactive-5.2-p15-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/87s0xncm1q94wxfma5iic506zxjj8h4z-bash-interactive-5.2-p15-info' from 'https://cache.nixos.org'...

[nix-shell:~]#
```
2. Run gc
```console
[nix-shell:~]# nix-store --gc
finding garbage collector roots...
deleting garbage...
deleting '/nix/store/9fxqcjkccfid5r5ng3d132i7ns968k49-bash-interactive-5.2-p15-doc'
deleting '/nix/store/87s0xncm1q94wxfma5iic506zxjj8h4z-bash-interactive-5.2-p15-info'
deleting '/nix/store/69y7c0rcb0liaqmvp1ajnncg0md743l2-shell.drv'
deleting '/nix/store/da9nic2c9k2xwgkar134nqdgxra6gcm9-bash-interactive-5.2-p15-debug'
deleting unused links...
note: currently hard linking saves -0.00 MiB
4 store paths deleted, 3.90 MiB freed
```
3. Install `bashInteractive` (adding `.out` doesn't change anything)
```console
[nix-shell:~]# nix-env --profile "/nix/var/nix/profiles/test" --install --remove-all --prebuilt-only --attr "nixpkgs.bashInteractive"
these 3 paths will be fetched (1.65 MiB download, 3.93 MiB unpacked):
  /nix/store/da9nic2c9k2xwgkar134nqdgxra6gcm9-bash-interactive-5.2-p15-debug
  /nix/store/9fxqcjkccfid5r5ng3d132i7ns968k49-bash-interactive-5.2-p15-doc
  /nix/store/87s0xncm1q94wxfma5iic506zxjj8h4z-bash-interactive-5.2-p15-info
copying path '/nix/store/da9nic2c9k2xwgkar134nqdgxra6gcm9-bash-interactive-5.2-p15-debug' from 'https://cache.nixos.org'...
copying path '/nix/store/9fxqcjkccfid5r5ng3d132i7ns968k49-bash-interactive-5.2-p15-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/87s0xncm1q94wxfma5iic506zxjj8h4z-bash-interactive-5.2-p15-info' from 'https://cache.nixos.org'...
```
4. Run gc again:
```console
[nix-shell:~]# nix-store --gc
finding garbage collector roots...
deleting garbage...

deleting '/nix/store/9fxqcjkccfid5r5ng3d132i7ns968k49-bash-interactive-5.2-p15-doc'
deleting '/nix/store/87s0xncm1q94wxfma5iic506zxjj8h4z-bash-interactive-5.2-p15-info'
deleting '/nix/store/da9nic2c9k2xwgkar134nqdgxra6gcm9-bash-interactive-5.2-p15-debug'
deleting unused links...
note: currently hard linking saves -0.00 MiB
3 store paths deleted, 3.90 MiB freed
```

### Expected behavior

`nix-env` should either use (i.e. symlink) the installed outputs, or not fetch them in the first place. (Would also be nice if it'd respect selecting specific outputs with `--attr`.)

In the end, repeated runs of `nix-env --install` and `nix-store --gc` shouldn't do anything.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-12-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255195
