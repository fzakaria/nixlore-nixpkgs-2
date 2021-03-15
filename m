From: "bhpdt" <bhpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs.dockertools.buildLayeredImage: support custom layer packing strategies
Date: Mon, 15 Mar 2021 17:42:57 +0000
Message-ID: <116446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116446
X-GitHub-Login: bhpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The default algorithm does not work particularly well for some use cases, such
as applications with very large dependency closures when we want to optimize
iterative releases of the same application container rather than optimize across
different application containers.

Currently there's limited sharing, since almost all of the packages are in the
final layer along with the app itself. This commit adds a new layering strategy
which will emphasize cache hits for the application itself and the dependencies
closest to the application, which are the most likely to change, while leaving
the more-likely-to-be-constant low level dependencies smooshed into the first layer.

Since the current algorithm likely works well for many use cases, this leaves
the default unchanged, but enhances `buildLayeredImage` to be able to take a
per-nix-expression custom layering algorithm as a parameter.

Resolves #48462

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116446
base-commit: 529607debbfed484fb7a1ed79b526ca8821927a1
