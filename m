From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] igraph: 0.8.5 -> 0.9.1
Date: Wed, 24 Mar 2021 20:10:56 +0000
Message-ID: <117512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117512
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

`$out/lib/pkgconfig/igraph.pc` contains incorrect paths:
```
prefix=/nix/store/ik8rwy9kp31mhm5dni74icr90msy6dzf-igraph-0.9.0
exec_prefix=/nix/store/ik8rwy9kp31mhm5dni74icr90msy6dzf-igraph-0.9.0
libdir=${exec_prefix}//nix/store/ik8rwy9kp31mhm5dni74icr90msy6dzf-igraph-0.9.0/lib
includedir=${prefix}//nix/store/ik8rwy9kp31mhm5dni74icr90msy6dzf-igraph-0.9.0/include

Name: libigraph
Description: A library for creating and manipulating graphs
Version: 0.9.0
URL: https://igraph.org
Libs: -L${libdir} -ligraph
Libs.private: -lm -lstdc++ -lxml2 -lz -lgmp -lblas -lglpk -llapack -larpack
Cflags: -I${includedir}/igraph
```
Does someone knowledgable about CMake and pkg-config have time to dig into that? Upstream seems to have wanted to fix something similar with https://github.com/igraph/igraph/commit/8bf4adbe32de8e0a746fbf8b31268ff040cbe175, but it doesn't work for us.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117512
base-commit: 0708f10d37ba45bc1c7835fe3f6c065cdab994af
