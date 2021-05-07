From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging-next] haproxy: fix lua lib name, fix build
Date: Fri, 07 May 2021 21:18:02 +0000
Message-ID: <122106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122106
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Not sure when this started failing, but `haproxy` is an important networking tool.
```
  build flags: -j32 -l32 SHELL=/nix/store/75d0ra57gdcsmgqrrx42lrpvx97bvynb-bash-4.4-p23/bin/bash PREFIX=\$\{out\} TARGET=linux-glibc USE_OPENSSL=yes USE_ZLIB=yes USE_PCRE=yes USE_PCRE_JIT=yes USE_LUA=yes LUA_LIB=/nix/store/s8hkgf21kr74sg5raixwi44fph4d5clz-lua-5.3.6/lib LUA_INC=/nix/store/s8hkgf21kr74sg5raixwi44fph4d5clz-lua-5.3.6/include USE_SYSTEMD=yes USE_GETADDRINFO=1 EXTRA_OBJS=contrib/prometheus-exporter/service-prometheus.o CC=cc
  Makefile:584: *** unable to automatically detect the Lua library name, you can enforce its name with LUA_LIB_NAME=<name> (where <name> can be lua5.3, lua53, lua, ...).  Stop.
```
related: #122042 #122068

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122106
base-commit: 1ae6d3d02ffab3b33093f966bcd9d2136c2bd500
