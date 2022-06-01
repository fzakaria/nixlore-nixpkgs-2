From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernel-modules: inconsistent kernel versions: 5.15.z for 5.18.z
Date: Wed, 01 Jun 2022 16:43:05 +0000
Message-ID: <175776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175776
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

nixos-rebuild with linux-5.18 on current main branch commit 5a188dfbca95f5c13327a0606e407531329274e1

Last successful rebuild: 692517bf851f2d8d999f0ad50f53fa1d2dd5c8f9

### Build log
```
building '/nix/store/6bp60654n0psn638alm3vjjpi2cy1034-kernel-modules.drv'...
building '/nix/store/4fwvc8fnhqkhxc64dz17imz2hag3x00p-linux-5.18.1-modules.drv'...
created 22 symlinks in user environment
inconsistent kernel versions: 5.15.44
5.18.1
error: builder for '/nix/store/6bp60654n0psn638alm3vjjpi2cy1034-kernel-modules.drv' failed with exit code 1
created 22 symlinks in user environment
inconsistent kernel versions: 5.15.44
5.18.1
error: builder for '/nix/store/4fwvc8fnhqkhxc64dz17imz2hag3x00p-linux-5.18.1-modules.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/wjhk8n0i5r5mgspzyjq0kgh2anmxhvgp-linux-5.18.1-modules-shrunk.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m1yc0n7ng5f71k9rddx0bmxcgfy8g0jz-stage-1-init.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/06ada1zx99c7wnx4lxp05xyx993dzf87-initrd-linux-5.18.1.drv' failed to build
```
### Additional context

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.1, NixOS, 22.11 (Raccoon), 22.11.git.4cea7a03db4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos, nixos-small"`
 - channels(fabian): `"home-manager, nixos-19.03-19.03, nixos-19.09-19.09, nixos-20.03-20.03, nixos-20.09-20.09, nixos-21.05-21.05, nixos-21.11-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175776
