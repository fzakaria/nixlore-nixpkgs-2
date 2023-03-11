From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tracker via steam-fhs
Date: Sat, 11 Mar 2023 16:25:30 +0000
Message-ID: <220688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220688
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

Checkout #218143 and attempt to build steam-fhs via nixos/programs/steam module

### Build log

```
error: builder for '/nix/store/wdi5z3sx2fknvrh9b799j8yi790y6i13-tracker-3.5.0.rc.drv' failed with exit code 3
error: 1 dependencies of derivation '/nix/store/9zvas5ng2zq6270yk60dvg1x375phxhb-gtk+3-3.24.37.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bi588qd6z5wp7swkcp1lpdp5qfyg115p-steam-run-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b1ndpzd2nyzb6pwcgwfagb7ppljgx02v-steam-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6w8ygdiqnm5nh1y7la4f8slmazgr6vkn-steam-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sykhy6r0fwzkr2x9s7j2jycygsl72lx9-steam-run-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l5kr3653gxh998l267qy6rpk059jqrpk-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xcdjjckfc2ba286bwp0k99v30mg5ymli-steam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vf0frnx0ym9xqw9s5bwbixa6cs8f4fyv-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7b60cfnqck3spjjz57x1hl7b85nc4wma-steam.drv' failed to build
error: 2 dependencies of derivation '/nix/store/ly50j4f12j65v4356gc4cb460qd3848l-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3av31fxpzd8a8rk8gbkgay4qxshcz79v-steam-run_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hwqk2hj35g40a0w0dady5anjfzcwlp53-steam_fish-completions.drv' failed to build
error: 2 dependencies of derivation '/nix/store/472w93843vd6rx802bc6w6ab34jfzdax-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k2i17mmq34221shsx8yh257y2k6ni31g-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/njhvvw9jl2c39qal7i2rlkmx9vzprn1b-etc-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3dz5cv2djl8idx9x80kr5b9ny49f8i69-man-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3yi8lzldins5zsfa7g6d1r66wcgwd5rj-set-environment.drv' failed to build
error: 2 dependencies of derivation '/nix/store/k1hcvh8q1dhs6mbsa55n7n2qm6b947ns-system_fish-completions.drv' failed to buil
```

```
Summary of Failures:

18/38 tracker:sparql / batch                          FAIL             1.05s   killed by signal 11 SIGSEGV
24/38 tracker:core+slow / sparql                      FAIL             2.29s   killed by signal 5 SIGTRAP
33/38 tracker:sparql / statement                      FAIL             1.03s   killed by signal 6 SIGABRT

Ok:                 35  
Expected Fail:      0   
Fail:               3   
Unexpected Pass:    0   
Skipped:            0   
Timeout:            0 
```

### Additional context


### Notify maintainers

nixos/programs/steam /cc @mkg20001 

pkgs/games/steam/runtime /cc @hrdinka @abbradar 

pkgs/games/steam/steam /cc @jagajaga @jonringer 

### Metadata


```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.3, NixOS, 23.05 (Stoat), 23.05.git.90e8313fefb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos, nixos-small"`
 - channels(fabian): `"home-manager, nixos-19.03-19.03, nixos-19.09-19.09, nixos-20.03-20.03, nixos-20.09-20.09, nixos-21.05-21.05, nixos-21.11-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220688
