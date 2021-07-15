From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networkmanager fails to build
Date: Thu, 15 Jul 2021 22:06:26 +0000
Message-ID: <130314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130314
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
networkmanager> [660/794] Generating nm-settings-docs-gir.xml with a custom command (...)
networkmanager> FAILED: libnm/nm-settings-docs-gir.xml
networkmanager> /nix/store/474dmx1nykp1yf0r23j5h1xfjbl2q7mz-meson-0.57.1/bin/meson --internal exe --unpickle /build/NetworkManager-1.30.4/build/meson-private/meson_exe_env_6e81983234219c52729d5f4793394a3606febab7.dat
networkmanager> while executing ['env', 'GI_TYPELIB_PATH=/build/NetworkManager-1.30.4/build/libnm:/nix/store/h17lhcb4z8fgbg1p8zppbfg7p1cb2ipk-gobject-introspection-1.68.0/lib/girepository-1.0:/nix/store/4kw024wp70bczsx10fsddvb2lr0kfydx-polkit-0.118/lib/girepository-1.0:/nix/store/jpaf34drvcpkijgj2a95pmsc4hs4xafk-modem-manager-1.14.12/lib/girepository-1.0:/nix/store/di6gbnyci4mmvmkgij548s3z1jrxglfb-libsoup-2.72.0/lib/girepository-1.0\n', 'LD_LIBRARY_PATH=/build/NetworkManager-1.30.4/build/libnm', '/build/NetworkManager-1.30.4/tools/generate-docs-nm-settings-docs-gir.py', '--lib-path', '/build/NetworkManager-1.30.4/build/libnm', '--gir', 'libnm/NM-1.0.gir', '--output', 'libnm/nm-settings-docs-gir.xml']
networkmanager> /build/NetworkManager-1.30.4/tools/generate-docs-nm-settings-docs-gir.py:239: Warning: g_param_spec_pool_lookup: assertion 'pool != NULL' failed
networkmanager>   setting = new_func()
networkmanager> /build/NetworkManager-1.30.4/tools/generate-docs-nm-settings-docs-gir.py:239: Warning: g_param_spec_pool_insert: assertion 'pool != NULL' failed
networkmanager>   setting = new_func()
networkmanager> /build/NetworkManager-1.30.4/tools/generate-docs-nm-settings-docs-gir.py:239: Warning: g_param_spec_pool_list: assertion 'pool != NULL' failed
networkmanager>   setting = new_func()
networkmanager> Traceback (most recent call last):
networkmanager>   File "/build/NetworkManager-1.30.4/tools/generate-docs-nm-settings-docs-gir.py", line 249, in <module>
networkmanager>     setting.props.name,
networkmanager> AttributeError: 'gi._gi.GProps' object has no attribute 'name'
```
**To Reproduce**
Steps to reproduce the behavior:
1. try to build networkmanager, while bluetooth is enabled (I think an overlay containing `final: prev: { bluezSupport = true; withBluez = true; }` suffices)
2. see error

I'm not exactly sure if that really works, but using:
```sh
git clone https://github.com/zseri/nixos-configs zseri-nixos-configs
cd zseri-nixos-configs
git checkout f6479de2a4c5637ed1642d9ae27f97de3749da87
nix build -v -L --keep-failed '.#'nixosConfigurations.burton.config.system.build.toplevel
```
should be enough to trigger it.
(this alternative way requires a system with `ca-derivations ca-references flakes nix-command` at-least in `experimental-features` in `nix.conf` to work and might take a while (as it builds the complete system closure, it took me ~3 days). sometimes it is possible to leverage my binary cache, tho.. https://github.com/zseri/nixos-configs/blob/f6479de2a4c5637ed1642d9ae27f97de3749da87/utils/ytrizja.nix#L42-L43)

dependees might be interesting:
```
error: 1 dependencies of derivation '/nix/store/ig642hs4gjimcga1zzazxxq6m7fx71hn-libproxy-0.4.17.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k2l1yf5881gndna8gb8d9fhn1q0xx6c5-glib-networking-2.68.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8iyhpvnivkc2l4q2c6xa6azw2qyggy5a-inkscape-1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nwlwna7wgwcvqm9w69k9zizkxaaw8zg7-wpa_gui-2.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yvdfia1dz3cqbm1c5nwgw0slhsz2cq5z-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9pn7v7x88nq3lp0dbav334mzvg56v1h1-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7di64195zfc516m2h9130irr703k9x1q-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iinza7m54jnkpbriknkjzbjjmcilr9x5-unit-polkit.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zzyy1ghs04xsdmax62qgdq1ikr7mib3v-unit-systemd-fsck-.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j24pf9i9zx09c47kqc05r0rjxr8i7vaa-unit-dbus.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nmxhpn9d2g8wh65qwii05ap8nvq9dhns-unit-dbus.service.drv' failed to build
error: 4 dependencies of derivation '/nix/store/yzafm9zvn7dwn891l7sjr162yyyndyyj-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1b1hsz4k3wm52p9jgmv0nlcxdjb1dnfd-user-units.drv' failed to build
error: 4 dependencies of derivation '/nix/store/1rzdap9cixfzsjmy5dh2k3z2l0nam67b-etc.drv' failed to build
error: 2 dependencies of derivation '/nix/store/p5iygn7i7gz64jv186l83m2fa0xnra79-nixos-system-burton-21.11.20210713.c149772.drv' failed to build
```
**Expected behavior**
networkmanager should build successfully

**Additional context**
Stated above (In 'To Reproduce')

**Notify maintainers**
@phreedom @domenkozar @obadz (and maybe @jtojnar)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.11.20210713.c149772 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210713_eb47889`
 - nixpkgs: `/etc/nix-flake-channels/nixpkgs`

Maintainer information:
```yaml
attribute:
  - networkmanager
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130314
