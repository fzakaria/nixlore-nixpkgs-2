From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesa: Set datadir so that the path to the DriConf defaults is correct
Date: Sat, 06 Jun 2020 14:37:54 +0000
Message-ID: <89657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89657
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This should fix #89421. Unfortunately it results in a cyclic dependency:
`cycle detected in the references of '/nix/store/4mnbqgm2a4b055mpmdak2b17ccp1ah82-mesa-20.0.2' from '/nix/store/br6c6zm6n8h48qyrb9a4qvf3nyqkcvr6-mesa-20.0.2-drivers'`

The cycle probably comes from `src/util/xmlconfig.c` in which case we cannot just drop the dependency. The problem is:
```
$ grep -R /nix/store/br6c6zm6n8h48qyrb9a4qvf3nyqkcvr6-mesa-20.0.2-drivers /nix/store/4mnbqgm2a4b055mpmdak2b17ccp1ah82-mesa-20.0.2
Binary file /nix/store/4mnbqgm2a4b055mpmdak2b17ccp1ah82-mesa-20.0.2/lib/libgbm.so.1 matches
Binary file /nix/store/4mnbqgm2a4b055mpmdak2b17ccp1ah82-mesa-20.0.2/lib/libgbm.so.1.0.0 matches
Binary file /nix/store/4mnbqgm2a4b055mpmdak2b17ccp1ah82-mesa-20.0.2/lib/libgbm.so matches
$ tree -a /nix/store/4mnbqgm2a4b055mpmdak2b17ccp1ah82-mesa-20.0.2
/nix/store/4mnbqgm2a4b055mpmdak2b17ccp1ah82-mesa-20.0.2
└── lib
    ├── libgbm.so -> libgbm.so.1
    ├── libgbm.so.1 -> libgbm.so.1.0.0
    ├── libgbm.so.1.0.0
    ├── libglapi.so -> libglapi.so.0
    ├── libglapi.so.0 -> libglapi.so.0.0.0
    └── libglapi.so.0.0.0
```
On NixOS we could use `/run/opengl-driver/share/` but then this wouldn't work on non-NixOS systems.

@vcunat any ideas what to do here?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89657
base-commit: 7e189c56a16382e1987a847b24bc34d8b957fd98
